import CoreLocation
import SwiftUI
import XCTest
@testable import UIComponents

@MainActor
final class InteractiveMapSnapshotTests: XCTestCase {
    func testLoadingStateSnapshotRendersImage() {
        let sut = InteractiveMapView(
            markers: [],
            initialRegion: MapRegionConfig(
                center: CLLocationCoordinate2D(latitude: -12.0464, longitude: -77.0428),
                latitudeDelta: 0.1,
                longitudeDelta: 0.1
            ),
            viewState: .loading,
            locationPermissionProvider: LocationPermissionProviderStub()
        )
        .frame(width: 320, height: 200)

        let renderer = ImageRenderer(content: sut)
        renderer.scale = 1

        let image = renderer.uiImage

        XCTAssertNotNil(image)
        XCTAssertEqual(image?.size.width, 320)
        XCTAssertEqual(image?.size.height, 200)
    }
}

private struct LocationPermissionProviderStub: MapLocationPermissionProviding {
    var isAuthorized: Bool = false
    func requestPermissionIfNeeded() {}
}
