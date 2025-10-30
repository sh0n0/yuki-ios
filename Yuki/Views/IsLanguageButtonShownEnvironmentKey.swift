import SwiftUI

private struct IsLanguageButtonShownKey: EnvironmentKey {
    static let defaultValue: Binding<Bool> = .constant(false)
}

extension EnvironmentValues {
    var isLanguageButtonShown: Binding<Bool> {
        get { self[IsLanguageButtonShownKey.self] }
        set { self[IsLanguageButtonShownKey.self] = newValue }
    }
}
