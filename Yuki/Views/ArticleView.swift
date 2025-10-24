import SwiftUI

struct ArticleView: View {
    @State private var viewModel = ArticleViewModel()
    @Namespace private var namespace

    let languageCode: LanguageCode
    let title: String

    // Split text into paragraphs by newline
    private func splitParagraphs(_ fullText: String) -> [String] {
        fullText
            .split(separator: "\n")
            .map { String($0).trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }

    // Split a paragraph into sentences by period, preserving the period
    private func splitSentences(_ text: String) -> [String] {
        let parts =
            text
            .components(separatedBy: ".")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        return parts.map { $0 + "." }
    }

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
                    )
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
                            let paragraphs = splitParagraphs(article.text)
                            ForEach(Array(paragraphs.enumerated()), id: \.offset) {
                                pIndex, paragraph in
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
                                    let sentences = splitSentences(paragraph)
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
        }.task {
            await viewModel.generateArticle(languageCode: languageCode, title: title)
        }
    }
}

#Preview {
    ArticleView(languageCode: .fr, title: "Pomme")
}
