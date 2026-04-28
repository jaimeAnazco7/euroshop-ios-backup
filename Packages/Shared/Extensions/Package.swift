// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Extensions",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Extensions", targets: ["Extensions"])
    ],
    targets: [
        .target(name: "Extensions", dependencies: []),
        .testTarget(name: "ExtensionsTests", dependencies: ["Extensions"])
    ]
)
