// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "Maps",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Maps", targets: ["Maps"])
    ],
    dependencies: [
      .package(path: "../AppConfiguration"),
      .package(path: "../../Shared/DesignSystem"),
      .package(url: "https://github.com/googlemaps/ios-maps-sdk", from: "9.0.0")
    ],
    targets: [
        .target(
          name: "Maps",
          dependencies: ["AppConfiguration", "DesignSystem", .product(name: "GoogleMaps", package: "ios-maps-sdk")]
        ),
        .testTarget(name: "MapsTests", dependencies: ["Maps"])
    ]
)
