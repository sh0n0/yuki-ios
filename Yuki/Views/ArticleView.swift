import SwiftUI

struct ArticleView: View {
    @State private var viewModel = ArticleViewModel()
    
    var body: some View {
        Group {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView()
            case .loaded(let article):
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        Text(article.title)
                            .font(.largeTitle)
                            .bold()
                            .padding(.bottom, 4)
                        if let url = article.imageUrl, let imageURL = URL(string: url) {
                            ArticleImage(url: imageURL)
                        }
                        Text(article.text)
                            .font(.body)
                            .padding(.top, 4)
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
