// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Preferences",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Preferences", targets: ["Preferences"])
    ],
    dependencies: [
        .package(path: "../Storage"),
        .package(path: "../Logging"),
    ],
    targets: [
        .target(name: "Preferences", dependencies: ["Storage", "Logging"]),
        .testTarget(name: "PreferencesTests", dependencies: ["Preferences"])
    ]
)
