// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "SharedDomain",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "SharedDomain", targets: ["SharedDomain"])
    ],
    targets: [
        .target(name: "SharedDomain", dependencies: []),
        .testTarget(name: "SharedDomainTests", dependencies: ["SharedDomain"])
    ]
)
