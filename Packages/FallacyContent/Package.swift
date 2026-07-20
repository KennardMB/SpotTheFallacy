// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "FallacyContent",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "FallacyContent", targets: ["FallacyContent"])
    ],
    targets: [
        .target(
            name: "FallacyContent",
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "FallacyContentTests",
            dependencies: ["FallacyContent"]
        )
    ]
)
