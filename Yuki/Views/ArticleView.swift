import SwiftUI

struct ArticleView: View {
    @State private var viewModel = ArticleViewModel()
    @Namespace private var namespace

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
                        VStack(alignment: .leading, spacing: 12) {
                            Text(article.title)
                                .font(.largeTitle)
                                .bold()
                                .padding(.bottom, 4)
                            if let url = article.imageUrl, let imageURL = URL(string: url) {
                                ArticleImage(url: imageURL)
                            }
                            ForEach(article.text.split(separator: "\n").map { String($0) }, id: \.self) { paragraph in
                                Text(paragraph)
                                    .foregroundStyle(.primary)
                                    .matchedGeometryEffect(id: paragraph, in: namespace)
                                    .onTapGesture {
                                        withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                                            viewModel.selectText(text: paragraph)
                                        }
                                    }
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
            await viewModel.generateArticle(languageCode: .fr, title: "Pomme")
        }
    }
}
