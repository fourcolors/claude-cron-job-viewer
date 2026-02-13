// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ClaudeScheduler",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(name: "ClaudeScheduler", targets: ["ClaudeScheduler"])
    ],
    dependencies: [],
    targets: [
        .executableTarget(
            name: "ClaudeScheduler",
            dependencies: [],
            path: "Sources/ClaudeScheduler"
        ),
        .testTarget(
            name: "ClaudeSchedulerTests",
            dependencies: ["ClaudeScheduler"],
            path: "Tests/ClaudeSchedulerTests"
        )
    ]
)
