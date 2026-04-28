// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Mocks",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Mocks", targets: ["Mocks"])
    ],
    targets: [
        .target(name: "Mocks", dependencies: [])
    ]
)
