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
}
