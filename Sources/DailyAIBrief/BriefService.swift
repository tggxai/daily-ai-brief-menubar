import Foundation

enum BriefError: LocalizedError {
    case invalidResponse

    var errorDescription: String? {
        "The Daily AI Brief is temporarily unavailable"
    }
}

actor BriefService {
    static let defaultFeedURL = URL(
        string: "https://tggai.cn/content-agent/data/daily-brief-en.json"
    )!
    static let fullBriefURL = URL(
        string: "https://tggai.cn/content-agent/en.html#daily-brief"
    )!

    private let session: URLSession
    private let feedURL: URL

    init(session: URLSession = .shared, feedURL: URL = BriefService.defaultFeedURL) {
        self.session = session
        self.feedURL = feedURL
    }

    func fetchBrief() async throws -> DailyNewsBrief {
        var request = URLRequest(
            url: feedURL,
            cachePolicy: .reloadIgnoringLocalAndRemoteCacheData,
            timeoutInterval: 20
        )
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("no-cache", forHTTPHeaderField: "Cache-Control")

        let (data, response) = try await session.data(for: request)
        guard let http = response as? HTTPURLResponse,
              (200..<300).contains(http.statusCode)
        else {
            throw BriefError.invalidResponse
        }

        return try JSONDecoder().decode(DailyNewsBrief.self, from: data)
    }
}
