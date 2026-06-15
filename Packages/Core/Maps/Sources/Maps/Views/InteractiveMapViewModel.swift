import Foundation

@MainActor
final class InteractiveMapViewModel {
    private let locationPermissionProvider: MapLocationPermissionProviding
    private let clusteringThreshold: Int

    init(
        locationPermissionProvider: MapLocationPermissionProviding,
        clusteringThreshold: Int
    ) {
        self.locationPermissionProvider = locationPermissionProvider
        self.clusteringThreshold = clusteringThreshold
    }

    func shouldEnableClustering(for markersCount: Int) -> Bool {
        markersCount > clusteringThreshold
    }

    func requestLocationIfNeeded(showsUserLocation: Bool) {
        guard showsUserLocation else { return }
        locationPermissionProvider.requestPermissionIfNeeded()
    }
}
