import SwiftUI

enum RootTab: String { case random, history }

struct RootTabView: View {
    @AppStorage("root.tab.selection") private var selectionRaw = RootTab.random.rawValue
    private var selection: Binding<RootTab> {
        Binding(
            get: { RootTab(rawValue: selectionRaw) ?? .random },
            set: { selectionRaw = $0.rawValue }
        )
    }

    @LanguageCodeStorage private var languageCode

    @State private var showingLanguagePicker = false
    @State private var isLanguageButtonShown = true

    var body: some View {
        ZStack {
            TabView(selection: selection) {
                RandomArticlesView(languageCode: languageCode)
                    .tabItem { Label("Random", systemImage: "shuffle") }
                    .tag(RootTab.random)
                    .environment(\.isLanguageButtonShown, $isLanguageButtonShown)

                ReadingHistoryView(languageCode: languageCode)
                    .tabItem { Label("History", systemImage: "book") }
                    .tag(RootTab.history)
                    .environment(\.isLanguageButtonShown, $isLanguageButtonShown)
            }
            if isLanguageButtonShown {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        LanguageButton(flagText: languageCode.flag) {
                            showingLanguagePicker = true
                        }
                        .padding(.bottom, 30)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
        }
        .sheet(isPresented: $showingLanguagePicker) {
            LanguagePickerSheet(selectedLanguage: $languageCode)
        }
    }
}
