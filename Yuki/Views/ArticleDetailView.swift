import Foundation
import SwiftUI

struct ArticleDetailView: View {
    var text: String
    @Bindable var viewModel: ArticleViewModel
    var namespace: Namespace.ID
    @State private var isAppearing = false

    private var isPresented: Binding<Bool> {
        Binding(
            get: { viewModel.selectedText != nil },
            set: {
                if !$0 {
                    withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
                        viewModel.clearSelectedText()
                    }
                }
            }
        )
    }

    var body: some View {
        SwipeableDismissView(isPresented: isPresented) {
            VStack(alignment: .leading, spacing: 0) {
                // Navigation bar
                HStack {
                    Button(action: {
                        withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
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

                // Selected text display
                VStack(alignment: .leading, spacing: 16) {
                    Text(text)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .matchedGeometryEffect(id: "sentence_\(text.hashValue)", in: namespace)
                        .opacity(isAppearing ? 1 : 0)
                        .offset(y: isAppearing ? 0 : 8)
                        .animation(
                            .spring(response: 0.35, dampingFraction: 0.9), value: isAppearing
                        )
                        .onTapGesture {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
                                viewModel.clearSelectedText()
                            }
                        }
                }
                .padding([.horizontal, .top])
                .padding(.top, 16)
                .padding(.bottom, 24)

                // Scrollable explanation area
                ScrollView {
                    VStack(spacing: 16) {
                        if let explanation = viewModel.explanation {
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Image(systemName: "lightbulb.fill")
                                        .foregroundStyle(.yellow)
                                    Text("Explanation")
                                        .font(.headline)
                                }
                                Text(explanation)
                                    .foregroundStyle(.secondary)
                                    .font(.subheadline)
                            }
                            .padding()
                            .background(Color(uiColor: .secondarySystemBackground))
                            .cornerRadius(8)
                            .opacity(isAppearing ? 1 : 0)
                            .scaleEffect(isAppearing ? 1.0 : 0.98)
                            .animation(
                                .spring(response: 0.3, dampingFraction: 0.9), value: isAppearing
                            )
                            .transition(.opacity)
                        } else {
                            HStack {
                                ProgressView()
                                    .controlSize(.small)
                                Text("Loading explanation...")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 24)
                            .opacity(isAppearing ? 1 : 0)
                            .scaleEffect(isAppearing ? 1.0 : 0.98)
                            .animation(
                                .spring(response: 0.3, dampingFraction: 0.9), value: isAppearing
                            )
                            .transition(.opacity)
                        }
                    }
                    .padding()
                    .animation(
                        .spring(response: 0.35, dampingFraction: 0.9), value: viewModel.explanation)
                }
            }
            .background(Color(uiColor: .systemBackground))
            .onAppear { withAnimation { isAppearing = true } }
            .onDisappear { isAppearing = false }
        }
        .task {
            await viewModel.explain(text: text)
        }
    }
}
