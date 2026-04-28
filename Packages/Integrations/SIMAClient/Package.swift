// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "SIMAClient",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "SIMAClient", targets: ["SIMAClient"])
    ],
    dependencies: [
        .package(path: "../../Core/Networking")
    ],
    targets: [
        .target(name: "SIMAClient", dependencies: ["Networking"]),
        .testTarget(name: "SIMAClientTests", dependencies: ["SIMAClient"])
    ]
)
