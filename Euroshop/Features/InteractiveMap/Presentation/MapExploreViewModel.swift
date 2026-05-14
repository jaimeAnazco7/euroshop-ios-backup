import CoreLocation
import Foundation
import Observation
import UIComponents

/// Presentation state for the map demo screen.
/// Replace sample data with a use case / repository when backend integration exists.
@MainActor
@Observable
final class MapExploreViewModel {
    private(set) var markers: [MapMarker] = []
    private(set) var initialRegion: MapRegionConfig

    var mapStyle: MapMarkerStyle
    var mapViewState: MapViewState
    let clusteringThreshold: Int
    let showsUserLocation: Bool
    let locationPermissionProvider: MapLocationPermissionProviding

    var tappedMarkerSummary: String?

    init(
        clusteringThreshold: Int = 20,
        showsUserLocation: Bool = false,
        locationPermissionProvider: MapLocationPermissionProviding = DefaultLocationPermissionProvider()
    ) {
        self.clusteringThreshold = clusteringThreshold
        self.showsUserLocation = showsUserLocation
        self.locationPermissionProvider = locationPermissionProvider
        let center = CLLocationCoordinate2D(latitude: -12.0464, longitude: -77.0428)
        self.initialRegion = MapRegionConfig(
            center: center,
            latitudeDelta: 0.12,
            longitudeDelta: 0.12
        )
        // Pin tint matches default Euroshop brand (light) from `Theme+Euroshop`.
        self.mapStyle = MapMarkerStyle(
            iconSystemName: "mappin.circle.fill",
            tintColorHex: "#06B6D4"
        )
        self.mapViewState = .loading
    }

    func loadContent() {
        mapViewState = .loading
        let center = initialRegion.center
        // Spanish strings: user-visible mock labels (L-05 product copy).
        markers = [
            MapMarker(
                id: "store-downtown",
                coordinate: center,
                title: "Tienda centro",
                subtitle: "Lima",
                metadata: ["type": "store"]
            ),
            MapMarker(
                id: "store-north",
                coordinate: CLLocationCoordinate2D(
                    latitude: center.latitude + 0.02,
                    longitude: center.longitude + 0.02
                ),
                title: "Tienda norte",
                subtitle: "Showroom",
                metadata: [:]
            )
        ]
        mapViewState = .content
    }

    func handleMarkerTap(_ marker: MapMarker) {
        tappedMarkerSummary = marker.title ?? marker.id
    }

    func handleRegionChange(_: MapRegionConfig) {}

    func handleMapReady() {}
}
