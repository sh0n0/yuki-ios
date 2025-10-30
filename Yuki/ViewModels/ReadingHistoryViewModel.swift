import Foundation

@Observable
class ReadingHistoryViewModel {
    private let client: YukiAPIClient

    var state: LoadState<[ReadingHistory]> = .idle

    init(client: YukiAPIClient = .shared) {
        self.client = client
    }

    @MainActor
    func fetch(languageCode: LanguageCode) async {
        state = .loading
        do {
            let data = try await client.fetchReadingHistory(languageCode: languageCode)
            state = .loaded(data)
        } catch {
            state = .failed(error)
        }
    }
}
