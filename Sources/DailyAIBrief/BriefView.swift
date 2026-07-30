import AppKit
import SwiftUI

struct BriefView: View {
    @ObservedObject var model: BriefModel

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            header

            if let brief = model.brief {
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        topPick(brief.topPick)
                        stories(brief.stories)
                        opportunities(brief.opportunities)
                    }
                    .padding(.bottom, 2)
                }
                .scrollIndicators(.hidden)
            } else {
                ContentUnavailableView(
                    "Brief unavailable",
                    systemImage: "newspaper",
                    description: Text(model.errorMessage ?? "Loading today’s AI news…")
                )
                .frame(maxHeight: .infinity)
            }

            footer
        }
        .padding(18)
        .frame(width: 390, height: 560)
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 3) {
                Text("DAILY AI BRIEF")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(.secondary)
                    .tracking(1.8)
                Text(model.brief?.date ?? "Today’s signals")
                    .font(.title2.bold())
                if let window = model.brief?.window {
                    Text(window)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer()
            Image(systemName: "newspaper.fill")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.blue)
                .symbolRenderingMode(.hierarchical)
        }
    }

    private func topPick(_ pick: BriefTopPick) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Best video opportunity", systemImage: "sparkles")
                .font(.caption.weight(.semibold))
                .foregroundStyle(.blue)
            Text(pick.title)
                .font(.headline)
                .fixedSize(horizontal: false, vertical: true)
            Text(pick.promise)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
            HStack {
                Text(pick.thumbnailText)
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 5)
                    .background(.blue.opacity(0.12), in: Capsule())
                Spacer()
                Text(pick.whyNow)
                    .font(.caption2)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
                    .multilineTextAlignment(.trailing)
            }
        }
        .padding(14)
        .background(.blue.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))
    }

    private func stories(_ items: [BriefStory]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionLabel("Ranked news", icon: "chart.bar.fill")
            ForEach(items.prefix(3)) { story in
                Link(destination: story.sourceURL) {
                    HStack(alignment: .top, spacing: 10) {
                        Text("\(story.rank)")
                            .font(.caption.bold())
                            .foregroundStyle(.white)
                            .frame(width: 22, height: 22)
                            .background(.blue, in: Circle())
                        VStack(alignment: .leading, spacing: 3) {
                            Text(story.company)
                                .font(.caption2.bold())
                                .foregroundStyle(.secondary)
                            Text(story.headline)
                                .font(.subheadline.weight(.semibold))
                                .foregroundStyle(.primary)
                                .fixedSize(horizontal: false, vertical: true)
                            Text(story.signal)
                                .font(.caption2)
                                .foregroundStyle(.blue)
                        }
                        Spacer(minLength: 0)
                        Image(systemName: "arrow.up.right")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                    .padding(10)
                    .background(.quaternary.opacity(0.45), in: RoundedRectangle(cornerRadius: 10))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func opportunities(_ items: [BriefOpportunity]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionLabel("Top content ideas", icon: "lightbulb.fill")
            ForEach(Array(items.prefix(3).enumerated()), id: \.element.id) { index, item in
                VStack(alignment: .leading, spacing: 3) {
                    HStack(alignment: .firstTextBaseline) {
                        Text("0\(index + 1)")
                            .font(.caption2.bold())
                            .foregroundStyle(.secondary)
                        Text(item.title)
                            .font(.subheadline.weight(.semibold))
                    }
                    Text(item.angle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.vertical, 3)
            }
        }
    }

    private func sectionLabel(_ title: String, icon: String) -> some View {
        Label(title.uppercased(), systemImage: icon)
            .font(.caption2.bold())
            .foregroundStyle(.secondary)
            .tracking(1.1)
    }

    private var footer: some View {
        HStack {
            if let updated = model.lastUpdated {
                Text("Updated \(updated, style: .relative) ago")
                    .foregroundStyle(.secondary)
            } else if let message = model.errorMessage {
                Text(message)
                    .foregroundStyle(.red)
                    .lineLimit(1)
            }
            Spacer()
            Button {
                NSWorkspace.shared.open(BriefService.fullBriefURL)
            } label: {
                Image(systemName: "safari")
            }
            .help("Open the full brief")
            Button {
                Task { await model.refresh() }
            } label: {
                Image(systemName: "arrow.clockwise")
            }
            .disabled(model.isRefreshing)
            .help("Refresh")
            Button("Quit") { NSApplication.shared.terminate(nil) }
        }
        .font(.caption)
    }
}
