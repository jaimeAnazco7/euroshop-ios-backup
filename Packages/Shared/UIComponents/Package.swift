// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "UIComponents",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "UIComponents", targets: ["UIComponents"])
    ],
    dependencies: [],
    targets: [
        .target(name: "UIComponents", dependencies: []),
        .testTarget(name: "UIComponentsTests", dependencies: ["UIComponents"])
    ]
)
