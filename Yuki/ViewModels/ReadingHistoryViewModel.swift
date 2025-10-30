import Foundation

@Observable
class ReadingHistoryViewModel {
    private let client: YukiAPIClient

    var state: LoadState<[ReadingHistory]> = .idle

    init(client: YukiAPIClient = .shared) {
        self.client = client
    }

    @MainActor
    func fetch() async {
        state = .loading
        do {
            let data = try await client.fetchReadingHistory(languageCode: .fr)
            state = .loaded(data)
        } catch {
            state = .failed(error)
        }
    }
}
