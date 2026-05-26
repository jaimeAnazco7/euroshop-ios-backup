import DesignSystem
import SwiftUI
import UIComponents

/// Demo screen wiring the reusable map without exposing the map SDK to feature modules.
struct MapExploreView: View {
    @Bindable var viewModel: MapExploreViewModel
    @Environment(\.theme) private var theme

    private enum Metrics {
        /// Matches auth screens horizontal rhythm (see `LoginView`).
        static let horizontalPadding: CGFloat = 24
        static let bottomInsetVertical: CGFloat = 12
    }

    var body: some View {
        ZStack {
            theme.colors.background
                .ignoresSafeArea()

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
        }
        .navigationTitle("Explorar mapa")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            viewModel.loadContent()
        }
        .safeAreaInset(edge: .bottom) {
            markerSummaryBar
        }
    }

    @ViewBuilder
    private var markerSummaryBar: some View {
        if let summary = viewModel.tappedMarkerSummary {
            Text(summary)
                .font(theme.typography.bodySmall)
                .foregroundStyle(theme.colors.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, theme.spacing.md)
                .padding(.vertical, Metrics.bottomInsetVertical)
                .frame(maxWidth: .infinity)
                .background(theme.colors.surface)
                .clipShape(RoundedRectangle(cornerRadius: theme.radius.md))
                .overlay(
                    RoundedRectangle(cornerRadius: theme.radius.md)
                        .stroke(theme.colors.border, lineWidth: 1)
                )
                .padding(.horizontal, Metrics.horizontalPadding)
                .padding(.bottom, theme.spacing.sm)
        }
    }
}

#Preview {
    NavigationStack {
        MapExploreView(viewModel: MapExploreViewModel())
    }
    .applyTheme(.euroshop)
}
