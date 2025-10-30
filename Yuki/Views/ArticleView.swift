import SwiftUI

struct ArticleView: View {
    @State private var viewModel = ArticleViewModel()
    @Namespace private var namespace

    let languageCode: LanguageCode
    let title: String

    @Environment(\.isLanguageButtonShown) private var isLanguageButtonShown

    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView()
            case .loaded(let article):
                if let selectedText = viewModel.selectedText {
                    ArticleDetailView(
                        text: selectedText,
                        viewModel: viewModel,
                        namespace: namespace
                    ).toolbar(.hidden, for: .navigationBar)
                } else {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 16) {
                            Text(article.title)
                                .font(.largeTitle)
                                .bold()
                                .padding(.bottom, 4)

                            if let url = article.imageUrl, let imageURL = URL(string: url) {
                                ArticleImage(url: imageURL)
                            }

                            // Paragraph sections
                            ForEach(Array(viewModel.paragraphs.enumerated()), id: \.offset) {
                                pIndex, sentences in
                                VStack(alignment: .leading, spacing: 8) {
                                    // Paragraph header / visual separator
                                    HStack(spacing: 8) {
                                        Circle()
                                            .fill(Color.accentColor.opacity(0.6))
                                            .frame(width: 6, height: 6)
                                        Rectangle()
                                            .fill(Color.secondary.opacity(0.25))
                                            .frame(height: 1)
                                            .cornerRadius(0.5)
                                    }
                                    .padding(.vertical, 8)

                                    // Sentences inside paragraph
                                    ForEach(Array(sentences.enumerated()), id: \.offset) {
                                        sIndex, sentence in
                                        Text(sentence)
                                            .font(.body)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .matchedGeometryEffect(
                                                id: "sentence_\(sentence.hashValue)", in: namespace
                                            )
                                            .onTapGesture {
                                                withAnimation(
                                                    .spring(response: 0.5, dampingFraction: 0.8)
                                                ) {
                                                    viewModel.selectText(text: sentence)
                                                }
                                            }
                                    }
                                }
                                .padding(.vertical, 6)
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                }
            case .failed(let error):
                Text(error.localizedDescription).foregroundStyle(.red)
            }
        }.toolbar(.hidden, for: .tabBar).task {
            await viewModel.generateArticle(languageCode: languageCode, title: title)
        }.onAppear {
            isLanguageButtonShown.wrappedValue = false
        }.onDisappear {
            isLanguageButtonShown.wrappedValue = true
        }
    }
}

#Preview {
    ArticleView(languageCode: .fr, title: "Pomme")
}
