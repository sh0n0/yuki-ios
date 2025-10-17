import SwiftUI

struct ArticleDetailView: View {
    var text: String
    @Bindable var viewModel: ArticleViewModel
    var namespace: Namespace.ID

    private var isPresented: Binding<Bool> {
        Binding(
            get: { viewModel.selectedText != nil },
            set: { if !$0 { viewModel.clearSelectedText() } }
        )
    }

    var body: some View {
        SwipeableDismissView(isPresented: isPresented) {
            VStack(alignment: .leading, spacing: 0) {
                // Navigation bar
                HStack {
                    Button(action: {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                            viewModel.clearSelectedText()
                        }
                    }) {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                        .foregroundStyle(.blue)
                    }

                    Spacer()
                }
                .padding()
                .background(Color(uiColor: .systemBackground))

                // Content
                ScrollView {
                    Text(text)
                        .matchedGeometryEffect(id: text, in: namespace)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .onTapGesture {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                viewModel.clearSelectedText()
                            }
                        }
                }
            }
            .background(Color(uiColor: .systemBackground))
        }
    }
}
