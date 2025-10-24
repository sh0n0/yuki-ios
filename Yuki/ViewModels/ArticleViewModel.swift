import Foundation

@Observable
class ArticleViewModel {
    private let client: YukiAPIClient

    var state: LoadState<Article> = .idle
    var lastError: Error?

    var paragraphs: [[String]] = []

    var selectedText: String? = nil
    var explanation: String? = nil

    init(client: YukiAPIClient = .shared) {
        self.client = client
    }

    @MainActor
    func generateArticle(languageCode: LanguageCode, title: String) async {
        state = .loading
        self.paragraphs = []
        lastError = nil
        do {
            let article = try await client.generateArticle(languageCode: languageCode, title: title)
            self.paragraphs = article.text.paragraphs.map { $0.sentences }
            self.state = .loaded(article)
        } catch {
            self.lastError = error
            self.state = .failed(error)
            print(error)
        }
    }

    @MainActor
    func explain(text: String) async {
        do {
            let explanation = try await client.explain(text: text)
            self.explanation = explanation
        } catch {
            print("Error explaining text: \(error)")
        }
    }

    func selectText(text: String) {
        self.selectedText = text
    }

    func clearSelectedText() {
        self.selectedText = nil
        self.explanation = nil
    }
}
