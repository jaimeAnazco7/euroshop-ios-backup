import MapKit
import SwiftUI

struct InteractiveMapRepresentable: UIViewRepresentable {
    let markers: [MapMarker]
    let initialRegion: MapRegionConfig
    let style: MapMarkerStyle
    let showsUserLocation: Bool
    let shouldCluster: Bool
    let onMarkerTap: (MapMarker) -> Void
    let onRegionChange: (MapRegionConfig) -> Void
    let onMapReady: () -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView(frame: .zero)
        mapView.delegate = context.coordinator
        mapView.mapType = .standard
        mapView.showsUserLocation = showsUserLocation
        mapView.pointOfInterestFilter = .includingAll
        mapView.register(MKMarkerAnnotationView.self, forAnnotationViewWithReuseIdentifier: Coordinator.annotationReuseID)
        mapView.register(MKMarkerAnnotationView.self, forAnnotationViewWithReuseIdentifier: Coordinator.clusterReuseID)
        context.coordinator.syncMarkers(on: mapView, markers: markers, style: style, shouldCluster: shouldCluster)
        onMapReady()
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.showsUserLocation = showsUserLocation
        context.coordinator.parent = self
        // MKMapView often has zero bounds in makeUIView; applying the region here fixes blank maps after layout.
        context.coordinator.applyInitialRegionIfNeeded(on: uiView, region: initialRegion.region)
        context.coordinator.syncMarkers(on: uiView, markers: markers, style: style, shouldCluster: shouldCluster)
    }
}

extension InteractiveMapRepresentable {
    final class Coordinator: NSObject, MKMapViewDelegate {
        static let annotationReuseID = "InteractiveMapMarkerView"
        static let clusterReuseID = "InteractiveMapClusterView"

        var parent: InteractiveMapRepresentable
        private var markersByID: [String: MapMarker] = [:]
        private var didApplyInitialRegion = false

        init(parent: InteractiveMapRepresentable) {
            self.parent = parent
        }

        func applyInitialRegionIfNeeded(on mapView: MKMapView, region: MKCoordinateRegion) {
            guard !didApplyInitialRegion, mapView.bounds.width > 1, mapView.bounds.height > 1 else { return }
            mapView.setRegion(region, animated: false)
            didApplyInitialRegion = true
        }

        func syncMarkers(
            on mapView: MKMapView,
            markers: [MapMarker],
            style: MapMarkerStyle,
            shouldCluster: Bool
        ) {
            let existing = mapView.annotations.compactMap { $0 as? MarkerAnnotation }
            mapView.removeAnnotations(existing)

            let annotations = markers.map {
                MarkerAnnotation(marker: $0, style: style, shouldCluster: shouldCluster)
            }
            markersByID = Dictionary(uniqueKeysWithValues: markers.map { ($0.id, $0) })
            mapView.addAnnotations(annotations)
        }

        func mapView(_ mapView: MKMapView, regionDidChangeAnimated _: Bool) {
            parent.onRegionChange(MapRegionConfig(region: mapView.region))
        }

        func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
            guard
                let markerAnnotation = view.annotation as? MarkerAnnotation,
                let marker = markersByID[markerAnnotation.markerID]
            else {
                return
            }

            parent.onMarkerTap(marker)
        }

        func mapView(_: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            if annotation is MKUserLocation {
                return nil
            }

            if let cluster = annotation as? MKClusterAnnotation {
                let view = MKMarkerAnnotationView(annotation: cluster, reuseIdentifier: Self.clusterReuseID)
                view.markerTintColor = .systemGray
                view.glyphText = "\(cluster.memberAnnotations.count)"
                return view
            }

            guard let markerAnnotation = annotation as? MarkerAnnotation else {
                return nil
            }

            let view = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: Self.annotationReuseID)
            view.canShowCallout = true
            view.markerTintColor = markerAnnotation.style.tintColor
            view.glyphImage = UIImage(systemName: markerAnnotation.style.iconSystemName)
            view.clusteringIdentifier = markerAnnotation.shouldCluster ? "interactive-map-cluster" : nil
            return view
        }
    }
}

private final class MarkerAnnotation: NSObject, MKAnnotation {
    let markerID: String
    let style: MapMarkerStyle
    let shouldCluster: Bool
    let coordinate: CLLocationCoordinate2D
    let title: String?
    let subtitle: String?

    init(marker: MapMarker, style: MapMarkerStyle, shouldCluster: Bool) {
        markerID = marker.id
        coordinate = marker.coordinate
        title = marker.title
        subtitle = marker.subtitle
        self.style = style
        self.shouldCluster = shouldCluster
    }
}
