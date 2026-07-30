import Foundation

struct DailyNewsBrief: Decodable, Equatable, Sendable {
    let date: String
    let window: String
    let timezone: String
    let updatedLabel: String
    let stories: [BriefStory]
    let opportunities: [BriefOpportunity]
    let topPick: BriefTopPick
}

struct BriefStory: Decodable, Equatable, Identifiable, Sendable {
    let company: String
    let headline: String
    let summary: String
    let rank: Int
    let signal: String
    let sourceURL: URL

    var id: Int { rank }

    enum CodingKeys: String, CodingKey {
        case company, headline, summary, rank, signal
        case sourceURL = "sourceUrl"
    }
}

struct BriefOpportunity: Decodable, Equatable, Identifiable, Sendable {
    let title: String
    let angle: String
    let format: String
    let fit: String
    let coverage: String

    var id: String { title }
}

struct BriefTopPick: Decodable, Equatable, Sendable {
    let eyebrow: String
    let title: String
    let promise: String
    let hook: String
    let thumbnailText: String
    let whyNow: String
}
