import Foundation
import Testing
@testable import DailyAIBrief

@Test func decodesPublishedFeedShape() throws {
    let url = try #require(Bundle.module.url(
        forResource: "daily-brief",
        withExtension: "json",
        subdirectory: "Fixtures"
    ))
    let data = try Data(contentsOf: url)
    let brief = try JSONDecoder().decode(DailyNewsBrief.self, from: data)

    #expect(brief.timezone == "Asia/Shanghai")
    #expect(brief.stories.first?.rank == 1)
    #expect(brief.opportunities.count == 3)
    #expect(!brief.topPick.thumbnailText.isEmpty)
}
