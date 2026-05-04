import SwiftUI
import UIComponents

/// Demo screen wiring the reusable map without exposing MapKit to the rest of the app.
struct MapExploreView: View {
    @Bindable var viewModel: MapExploreViewModel

    var body: some View {
        InteractiveMapView(
            markers: viewModel.markers,
            initialRegion: viewModel.initialRegion,
            style: viewModel.mapStyle,
            showsUserLocation: viewModel.showsUserLocation,
            clusteringThreshold: viewModel.clusteringThreshold,
            viewState: viewModel.mapViewState,
            locationPermissionProvider: viewModel.locationPermissionProvider,
            onMarkerTap: { viewModel.handleMarkerTap($0) },
            onRegionChange: { viewModel.handleRegionChange($0) },
            onMapReady: { viewModel.handleMapReady() }
        )
        .navigationTitle("Map")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            viewModel.loadContent()
        }
        .safeAreaInset(edge: .bottom) {
            if let summary = viewModel.tappedMarkerSummary {
                Text(summary)
                    .font(.footnote)
                    .padding(8)
                    .frame(maxWidth: .infinity)
                    .background(.ultraThinMaterial)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MapExploreView(viewModel: MapExploreViewModel())
    }
}
