import XCTest
@testable import UIComponents

@MainActor
final class InteractiveMapViewModelTests: XCTestCase {
    func testShouldEnableClusteringWhenMarkersExceedThreshold() {
        let viewModel = InteractiveMapViewModel(
            locationPermissionProvider: LocationPermissionProviderSpy(),
            clusteringThreshold: 3
        )

        XCTAssertTrue(viewModel.shouldEnableClustering(for: 4))
        XCTAssertFalse(viewModel.shouldEnableClustering(for: 3))
    }

    func testRequestLocationIfNeededWhenFlagIsTrue() {
        let permissionSpy = LocationPermissionProviderSpy()
        let viewModel = InteractiveMapViewModel(
            locationPermissionProvider: permissionSpy,
            clusteringThreshold: 10
        )

        viewModel.requestLocationIfNeeded(showsUserLocation: true)

        XCTAssertEqual(permissionSpy.requestPermissionCalls, 1)
    }

    func testRequestLocationIfNeededWhenFlagIsFalse() {
        let permissionSpy = LocationPermissionProviderSpy()
        let viewModel = InteractiveMapViewModel(
            locationPermissionProvider: permissionSpy,
            clusteringThreshold: 10
        )

        viewModel.requestLocationIfNeeded(showsUserLocation: false)

        XCTAssertEqual(permissionSpy.requestPermissionCalls, 0)
    }
}

private final class LocationPermissionProviderSpy: MapLocationPermissionProviding {
    var isAuthorized: Bool = false
    private(set) var requestPermissionCalls: Int = 0

    func requestPermissionIfNeeded() {
        requestPermissionCalls += 1
    }
}
