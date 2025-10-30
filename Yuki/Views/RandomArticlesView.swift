import SwiftUI

struct RandomArticlesView: View {
    let languageCode: LanguageCode
    @State private var viewModel = RandomArticlesViewModel()

    var body: some View {
        NavigationStack {
            Group {
                switch viewModel.state {
                case .idle, .loading:
                    ProgressView()
                case .loaded(let articles):
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 20) {
                            ForEach(Array(articles.enumerated()), id: \.offset) { index, article in
                                NavigationLink(
                                    destination: ArticleView(
                                        languageCode: languageCode, title: article.title)
                                ) {
                                    RandomArticleRowView(article: article)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                    }
                case .failed(let error):
                    VStack(spacing: 12) {
                        Text("Failed to load")
                            .foregroundStyle(.red)
                        Text(error.localizedDescription)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            Task { await viewModel.fetch(languageCode: languageCode) }
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        Task { await viewModel.fetch(languageCode: languageCode) }
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                    .help("Fetch another random article")
                }
            }
            .task(id: languageCode) {
                if case .idle = viewModel.state {
                    await viewModel.fetch(languageCode: languageCode)
                }
            }
        }
    }
}

#Preview {
    RandomArticlesView(languageCode: .fr)
}
