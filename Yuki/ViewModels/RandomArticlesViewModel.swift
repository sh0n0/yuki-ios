import Foundation

@Observable
class RandomArticlesViewModel {
    private let client: YukiAPIClient

    enum State: Equatable {
        case idle
        case loading
        case loaded([ArticleDescription])
        case failed(Error)

        static func == (lhs: State, rhs: State) -> Bool {
            switch (lhs, rhs) {
            case (.idle, .idle), (.loading, .loading):
                return true
            case (.loaded, .loaded):
                return true
            case (.failed, .failed):
                return true
            default:
                return false
            }
        }
    }

    var state: State = .idle
    var lastError: Error?

    init(client: YukiAPIClient = .shared) {
        self.client = client
    }

    @MainActor
    func fetch(languageCode: LanguageCode) async {
        state = .loading
        lastError = nil
        do {
            let articles = try await client.fetchRandomArticles(languageCode: languageCode)
            self.state = .loaded(articles)
        } catch {
            self.lastError = error
            self.state = .failed(error)
            print(error)
        }
    }
}
