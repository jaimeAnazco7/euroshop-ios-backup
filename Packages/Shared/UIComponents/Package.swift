// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "UIComponents",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "UIComponents", targets: ["UIComponents"])
    ],
    dependencies: [
        .package(path: "../DesignSystem"),
        .package(url: "https://github.com/googlemaps/ios-maps-sdk", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "UIComponents",
            dependencies: [
                "DesignSystem",
                .product(name: "GoogleMaps", package: "ios-maps-sdk")
            ]
        ),
        .testTarget(name: "UIComponentsTests", dependencies: ["UIComponents"])
    ]
)
