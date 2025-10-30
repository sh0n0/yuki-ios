import Foundation
import Moya

final class YukiAPIClient {
    static let shared = YukiAPIClient()
    private let provider = MoyaProvider<YukiAPI>()
    private let jsonDecoder = JSONDecoder()

    func generateArticle(
        languageCode: LanguageCode,
        title: String,
    ) async throws -> Article {
        let response = try await self.provider.asyncRequest(
            .generateArticle(languageCode: languageCode, title: title)
        )
        let decoded = try self.jsonDecoder.decode(
            ArticleResponse.self,
            from: response.data
        )
        return decoded.article
    }

    func fetchRandomArticles(languageCode: LanguageCode) async throws -> [ArticleDescription] {
        let response = try await self.provider.asyncRequest(
            .randomArticle(languageCode: languageCode))
        let decoded = try self.jsonDecoder.decode(RandomArticlesResponse.self, from: response.data)
        return decoded.articles
    }

    func fetchReadingHistory(languageCode: LanguageCode) async throws -> [ReadingHistory] {
        let response = try await self.provider.asyncRequest(
            .readingHistory(languageCode: languageCode))
        let decoded = try self.jsonDecoder.decode(ReadingHistoryResponse.self, from: response.data)
        return decoded.history
    }

    func explain(text: String) async throws -> String {
        let response = try await provider.asyncRequest(.explain(text: text))
        struct ExplainResponse: Decodable {
            let explanation: String
        }
        let decoded = try self.jsonDecoder.decode(ExplainResponse.self, from: response.data)
        return decoded.explanation
    }
}
