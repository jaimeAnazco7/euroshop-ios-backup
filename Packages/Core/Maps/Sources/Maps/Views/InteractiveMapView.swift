import SwiftUI

public struct InteractiveMapView: View {
    /// User-visible copy (product language is Spanish per L-05).
    private enum Copy {
        static let loadingMap = "Cargando mapa…"
    }

    private let markers: [MapMarker]
    private let initialRegion: MapRegionConfig
    private let style: MapMarkerStyle
    private let showsUserLocation: Bool
    private let clusteringThreshold: Int
    private let viewState: MapViewState
    private let onMarkerTap: (MapMarker) -> Void
    private let onRegionChange: (MapRegionConfig) -> Void
    private let onMapReady: () -> Void
    private let locationPermissionProvider: MapLocationPermissionProviding

    @State private var viewModel: InteractiveMapViewModel

    public init(
        markers: [MapMarker],
        initialRegion: MapRegionConfig,
        style: MapMarkerStyle = .init(),
        showsUserLocation: Bool = false,
        clusteringThreshold: Int = 20,
        viewState: MapViewState = .content,
        locationPermissionProvider: MapLocationPermissionProviding = DefaultLocationPermissionProvider(),
        onMarkerTap: @escaping (MapMarker) -> Void = { _ in },
        onRegionChange: @escaping (MapRegionConfig) -> Void = { _ in },
        onMapReady: @escaping () -> Void = {}
    ) {
        self.markers = markers
        self.initialRegion = initialRegion
        self.style = style
        self.showsUserLocation = showsUserLocation
        self.clusteringThreshold = clusteringThreshold
        self.viewState = viewState
        self.locationPermissionProvider = locationPermissionProvider
        self.onMarkerTap = onMarkerTap
        self.onRegionChange = onRegionChange
        self.onMapReady = onMapReady
        _viewModel = State(
            initialValue: InteractiveMapViewModel(
                locationPermissionProvider: locationPermissionProvider,
                clusteringThreshold: clusteringThreshold
            )
        )
    }

    public var body: some View {
        Group {
            switch viewState {
            case .loading:
                ProgressView(Copy.loadingMap)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .accessibilityLabel(Copy.loadingMap)
            case let .empty(message):
                VStack(spacing: 8) {
                    Image(systemName: "map")
                        .font(.title)
                    Text(message)
                        .font(.body)
                        .multilineTextAlignment(.center)
                }
                .padding(16)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            case .content:
                InteractiveMapRepresentable(
                    markers: markers,
                    initialRegion: initialRegion,
                    style: style,
                    showsUserLocation: showsUserLocation && locationPermissionProvider.isAuthorized,
                    shouldCluster: viewModel.shouldEnableClustering(for: markers.count),
                    onMarkerTap: onMarkerTap,
                    onRegionChange: onRegionChange,
                    onMapReady: onMapReady
                )
            }
        }
        .onAppear {
            viewModel.requestLocationIfNeeded(showsUserLocation: showsUserLocation)
        }
    }
}

#Preview {
    InteractiveMapView(
        markers: [
            MapMarker(
                id: "1",
                coordinate: .init(latitude: -12.0464, longitude: -77.0428),
                title: "Downtown store"
            ),
            MapMarker(
                id: "2",
                coordinate: .init(latitude: -12.0564, longitude: -77.0328),
                title: "North store"
            )
        ],
        initialRegion: .init(
            center: .init(latitude: -12.0464, longitude: -77.0428),
            latitudeDelta: 0.08,
            longitudeDelta: 0.08
        )
    )
    .frame(height: 320)
}
