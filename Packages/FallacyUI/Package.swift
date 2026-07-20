// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "FallacyUI",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "FallacyUI", targets: ["FallacyUI"])
    ],
    dependencies: [
        .package(path: "../FallacyContent")
    ],
    targets: [
        .target(
            name: "FallacyUI",
            dependencies: ["FallacyContent"]
        )
    ]
)
