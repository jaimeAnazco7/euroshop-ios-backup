// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "DeviceInfo",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "DeviceInfo", targets: ["DeviceInfo"])
    ],
    targets: [
        .target(name: "DeviceInfo", dependencies: []),
        .testTarget(name: "DeviceInfoTests", dependencies: ["DeviceInfo"])
    ]
)
