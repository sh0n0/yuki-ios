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

    var body: some View {
        TabView(selection: selection) {
            RandomArticlesView()
                .tabItem { Label("Random", systemImage: "shuffle") }
                .tag(RootTab.random)

            ReadingHistoryView()
                .tabItem { Label("History", systemImage: "book") }
                .tag(RootTab.history)
        }
    }
}
