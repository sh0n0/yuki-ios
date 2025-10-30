import Foundation

enum LanguageCode: String, CaseIterable, Codable {
    case fr, de, ru

    var displayName: String {
        switch self {
        case .fr: return "Français"
        case .de: return "Deutsch"
        case .ru: return "Русский"
        }
    }

    var flag: String {
        switch self {
        case .fr: return "🇫🇷"
        case .de: return "🇩🇪"
        case .ru: return "🇷🇺"
        }
    }
}
