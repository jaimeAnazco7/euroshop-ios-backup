// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Authentication",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Authentication", targets: ["Authentication"])
    ],
    dependencies: [
        .package(path: "../Storage"),
        .package(path: "../Logging")
    ],
    targets: [
        .target(name: "Authentication", dependencies: ["Storage", "Logging"]),
        .testTarget(name: "AuthenticationTests", dependencies: ["Authentication"])
    ]
)
