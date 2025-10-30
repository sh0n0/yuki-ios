import SwiftUI

struct ReadingHistoryView: View {
    let languageCode: LanguageCode
    @State private var viewModel = ReadingHistoryViewModel()

    var body: some View {
        NavigationStack {
            switch viewModel.state {
            case .idle, .loading:
                ProgressView()
            case .loaded(let entries):
                List {
                    ForEach(entries, id: \.articleId) { entry in
                        NavigationLink {
                            ArticleView(languageCode: languageCode, title: entry.title)
                        } label: {
                            HStack(alignment: .top, spacing: 12) {
                                ReadingHistoryImage(imageURLString: entry.imageUrl)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text(entry.title)
                                        .font(.headline)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }
            case .failed(let error):
                VStack(spacing: 12) {
                    Text("Failed to load reading history")
                        .foregroundStyle(.red)
                    Text(error.localizedDescription)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Button("Retry") {
                        Task { await viewModel.fetch(languageCode: languageCode) }
                    }
                }
            }
        }
        .task {
            await viewModel.fetch(languageCode: languageCode)
        }.navigationTitle("Reading History")
    }
}

#Preview {
    ReadingHistoryView(languageCode: .fr)
}
