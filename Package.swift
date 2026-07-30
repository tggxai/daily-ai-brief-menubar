// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "DailyAIBrief",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "DailyAIBrief", targets: ["DailyAIBrief"])
    ],
    targets: [
        .executableTarget(
            name: "DailyAIBrief",
            path: "Sources/DailyAIBrief"
        ),
        .testTarget(
            name: "DailyAIBriefTests",
            dependencies: ["DailyAIBrief"],
            path: "Tests/DailyAIBriefTests",
            resources: [.copy("Fixtures")]
        )
    ]
)
