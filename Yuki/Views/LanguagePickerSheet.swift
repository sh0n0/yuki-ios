import SwiftUI

struct LanguagePickerSheet: View {
    @Binding var selectedLanguage: LanguageCode
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                ForEach(LanguageCode.allCases, id: \.rawValue) { code in
                    Button {
                        selectedLanguage = code
                        dismiss()
                    } label: {
                        HStack {
                            Text(code.displayName)
                            Spacer()
                            if selectedLanguage == code {
                                Image(systemName: "checkmark")
                                    .foregroundStyle(.tint)
                                    .accessibilityHidden(true)
                            }
                        }
                        .foregroundStyle(selectedLanguage == code ? .primary : .secondary)
                    }
                }
            }
            .presentationDetents([.fraction(0.3), .medium])
            .presentationDragIndicator(.visible)
        }
    }
}

private struct _LanguagePickerSheet_PreviewsWrapper: View {
    @State private var selectedLanguage: LanguageCode = .fr

    var body: some View {
        LanguagePickerSheet(selectedLanguage: $selectedLanguage)
    }
}

#Preview("LanguagePickerSheet") {
    _LanguagePickerSheet_PreviewsWrapper()
}
