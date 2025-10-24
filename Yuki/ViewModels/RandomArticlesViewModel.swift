import Foundation

@Observable
class RandomArticlesViewModel {
    private let client: YukiAPIClient

    var state: LoadState<[ArticleDescription]> = .idle

    init(client: YukiAPIClient = .shared) {
        self.client = client
    }

    @MainActor
    func fetch(languageCode: LanguageCode) async {
        state = .loading
        do {
            let articles = try await client.fetchRandomArticles(languageCode: languageCode)
            self.state = .loaded(articles)
        } catch {
            self.state = .failed(error)
            print(error)
        }
    }
}
