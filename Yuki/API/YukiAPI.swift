internal import Alamofire
import Foundation
import Moya

enum YukiAPI {
    case generateArticle(languageCode: LanguageCode, title: String)
    case explain(text: String)
    case randomArticle(languageCode: LanguageCode)
}

extension YukiAPI: TargetType {
    // TODO: Use .xcconfig or something
    var baseURL: URL { URL(string: "http://localhost:8787")! }

    var path: String {
        switch self {
        case .generateArticle(let lang, let title):
            return "/\(lang.rawValue)/articles/\(title)"
        case .explain:
            return "/explain"
        case .randomArticle(let lang):
            return "/\(lang.rawValue)/articles/random"
        }
    }

    var method: Moya.Method {
        switch self {
        case .generateArticle:
            return .post
        case .explain:
            return .post
        case .randomArticle:
            return .get
        }
    }

    var task: Task {
        switch self {
        case .generateArticle:
            return .requestPlain
        case .explain(let text):
            let payload = ["text": text]
            return .requestJSONEncodable(payload)
        case .randomArticle:
            return .requestPlain
        }
    }

    var headers: [String: String]? {
        // TODO: Use .xcconfig or something
        let username = "xxx"
        let password = "xxx"
        let credentialData = "\(username):\(password)".data(using: .utf8)!
        let base64Credential = credentialData.base64EncodedString()

        return [
            "Content-Type": "application/json",
            "Authorization": "Basic \(base64Credential)",
        ]
    }
}

extension MoyaProvider {
    func asyncRequest(_ target: Target) async throws -> Response {
        try await withCheckedThrowingContinuation { continuation in
            self.request(target) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}
