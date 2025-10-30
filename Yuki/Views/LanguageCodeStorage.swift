import SwiftUI

// A reusable property wrapper that stores a LanguageCode value in UserDefaults via @AppStorage.
// It exposes a strongly-typed LanguageCode while persisting the underlying rawValue String.
@propertyWrapper
struct LanguageCodeStorage {
    private let key = "language.code"
    private let store: UserDefaults?

    // Backing storage for the raw string value in AppStorage
    @AppStorage var rawValue: String

    init(store: UserDefaults? = nil) {
        self.store = store
        if let store {
            self._rawValue = AppStorage(wrappedValue: LanguageCode.fr.rawValue, key, store: store)
        } else {
            self._rawValue = AppStorage(wrappedValue: LanguageCode.fr.rawValue, key)
        }
    }

    var wrappedValue: LanguageCode {
        get { LanguageCode(rawValue: rawValue) ?? .fr }
        nonmutating set { rawValue = newValue.rawValue }
    }

    var projectedValue: Binding<LanguageCode> {
        Binding(
            get: { wrappedValue },
            set: { wrappedValue = $0 }
        )
    }
}
