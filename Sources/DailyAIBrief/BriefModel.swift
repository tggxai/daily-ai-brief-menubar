import OSLog
import SwiftUI

@MainActor
final class BriefModel: ObservableObject {
    @Published var brief: DailyNewsBrief?
    @Published var lastUpdated: Date?
    @Published var isRefreshing = false
    @Published var errorMessage: String?

    private let service: BriefService
    private var refreshTask: Task<Void, Never>?
    private let logger = Logger(subsystem: "ai.tgg.DailyAIBrief", category: "feed")

    init(service: BriefService = BriefService()) {
        self.service = service
    }

    func start() {
        guard refreshTask == nil else { return }
        refreshTask = Task { [weak self] in
            guard let self else { return }
            await self.refresh()
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1_800))
                await self.refresh()
            }
        }
    }

    func refresh() async {
        guard !isRefreshing else { return }
        isRefreshing = true
        defer { isRefreshing = false }

        do {
            brief = try await service.fetchBrief()
            lastUpdated = .now
            errorMessage = nil
            logger.info("Daily AI Brief refreshed")
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "Could not load the Daily AI Brief"
            logger.error("Refresh failed: \(self.errorMessage ?? "Unknown error", privacy: .public)")
        }
    }
}
