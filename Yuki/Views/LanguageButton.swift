import SwiftUI

public struct LanguageButton: View {
    public let flagText: String
    public let action: () -> Void

    public init(flagText: String, action: @escaping () -> Void) {
        self.flagText = flagText
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Group {
                Text(flagText)
                    .font(.system(size: 24))
            }
            .frame(width: 56, height: 56)
            .background(.ultraThinMaterial, in: Circle())
            .overlay(
                Circle()
                    .strokeBorder(.quaternary, lineWidth: 0.5)
            )
            .shadow(color: Color.black.opacity(0.12), radius: 8, x: 0, y: 4)
        }
    }
}

#Preview {
    LanguageButton(flagText: "🇫🇷") {
        print("Language button tapped")
    }
}
