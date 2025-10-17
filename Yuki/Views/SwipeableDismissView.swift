import SwiftUI

/// A view that can be dismissed by swiping right
struct SwipeableDismissView<Content: View>: View {
    @Binding var isPresented: Bool
    let content: Content
    
    @State private var dragOffset: CGFloat = 0
    @GestureState private var dragState: DragState = .inactive
    
    enum DragState {
        case inactive
        case dragging(translation: CGSize)
        
        var translation: CGSize {
            switch self {
            case .inactive:
                return .zero
            case .dragging(let translation):
                return translation
            }
        }
        
        var isDragging: Bool {
            switch self {
            case .inactive:
                return false
            case .dragging:
                return true
            }
        }
    }
    
    private var swipeProgress: CGFloat {
        dragOffset + dragState.translation.width
    }
    
    init(isPresented: Binding<Bool>, @ViewBuilder content: () -> Content) {
        self._isPresented = isPresented
        self.content = content()
    }
    
    var body: some View {
        GeometryReader { geometry in
            content
                .offset(x: swipeProgress)
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0, coordinateSpace: .global)
                        .updating($dragState) { value, state, _ in
                            let horizontalAmount = value.translation.width
                            let verticalAmount = abs(value.translation.height)
                            
                            // Only respond when horizontal drag is dominant
                            if horizontalAmount > 0 {
                                // Determine direction first
                                if abs(horizontalAmount) > 10 || abs(verticalAmount) > 10 {
                                    if horizontalAmount > verticalAmount * 0.7 {
                                        state = .dragging(translation: value.translation)
                                    }
                                }
                            }
                        }
                        .onEnded { value in
                            let horizontalAmount = value.translation.width
                            let verticalAmount = abs(value.translation.height)
                            let predictedEndX = value.predictedEndTranslation.width
                            let velocity = predictedEndX - horizontalAmount
                            
                            // Dismiss if horizontal swipe is dominant and distance or velocity is sufficient
                            let shouldDismiss = (horizontalAmount > verticalAmount * 0.7) &&
                                              (horizontalAmount > geometry.size.width * 0.35 || velocity > 300)
                            
                            if shouldDismiss {
                                // Go back with swipe
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.9)) {
                                    isPresented = false
                                }
                                dragOffset = 0
                            } else {
                                // Return to original position if swipe distance is insufficient
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                                    dragOffset = 0
                                }
                            }
                        }
                )
        }
    }
}

/// View modifier to add swipeable dismiss functionality
struct SwipeableDismissModifier: ViewModifier {
    @Binding var isPresented: Bool
    
    func body(content: Content) -> some View {
        SwipeableDismissView(isPresented: $isPresented) {
            content
        }
    }
}

extension View {
    /// Adds swipeable dismiss functionality to a view
    func swipeableDismiss(isPresented: Binding<Bool>) -> some View {
        modifier(SwipeableDismissModifier(isPresented: isPresented))
    }
}
