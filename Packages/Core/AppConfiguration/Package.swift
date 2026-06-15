// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "AppConfiguration",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "AppConfiguration", targets: ["AppConfiguration"])
    ],
    targets: [
        .target(name: "AppConfiguration", dependencies: []),
        .testTarget(name: "AppConfigurationTests", dependencies: ["AppConfiguration"])
    ]
)
