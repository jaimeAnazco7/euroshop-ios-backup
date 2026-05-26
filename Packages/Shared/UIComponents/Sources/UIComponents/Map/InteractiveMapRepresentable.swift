import CoreLocation
import GoogleMaps
import SwiftUI
import UIKit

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

  func makeUIView(context: Context) -> GMSMapView {
    let camera = GMSCameraPosition.camera(
      withLatitude: initialRegion.center.latitude,
      longitude: initialRegion.center.longitude,
      zoom: initialRegion.googleMapsZoom
    )
    let mapView = GMSMapView(frame: .zero, camera: camera)
    mapView.delegate = context.coordinator
    mapView.isMyLocationEnabled = showsUserLocation
    mapView.settings.myLocationButton = showsUserLocation
    context.coordinator.syncMarkers(on: mapView, markers: markers, style: style)
    onMapReady()
    return mapView
  }

  func updateUIView(_ uiView: GMSMapView, context: Context) {
    uiView.isMyLocationEnabled = showsUserLocation
    uiView.settings.myLocationButton = showsUserLocation
    context.coordinator.parent = self
    context.coordinator.applyInitialRegionIfNeeded(on: uiView, region: initialRegion)
    context.coordinator.syncMarkers(on: uiView, markers: markers, style: style)
  }
}

extension InteractiveMapRepresentable {
  final class Coordinator: NSObject, GMSMapViewDelegate {
    var parent: InteractiveMapRepresentable
    private var markersByID: [String: MapMarker] = [:]
    private var gmsMarkersByID: [String: GMSMarker] = [:]
    private var didApplyInitialRegion = false

    init(parent: InteractiveMapRepresentable) {
      self.parent = parent
    }

    func applyInitialRegionIfNeeded(on mapView: GMSMapView, region: MapRegionConfig) {
      guard !didApplyInitialRegion, mapView.bounds.width > 1, mapView.bounds.height > 1 else { return }
      let camera = GMSCameraPosition.camera(
        withLatitude: region.center.latitude,
        longitude: region.center.longitude,
        zoom: region.googleMapsZoom
      )
      mapView.camera = camera
      didApplyInitialRegion = true
    }

    func syncMarkers(on mapView: GMSMapView, markers: [MapMarker], style: MapMarkerStyle) {
      for marker in gmsMarkersByID.values {
        marker.map = nil
      }
      gmsMarkersByID.removeAll()

      markersByID = Dictionary(uniqueKeysWithValues: markers.map { ($0.id, $0) })

      for marker in markers {
        let gmsMarker = GMSMarker(position: marker.coordinate)
        gmsMarker.title = marker.title
        gmsMarker.snippet = marker.subtitle
        gmsMarker.userData = marker.id
        if let icon = UIImage(systemName: style.iconSystemName) {
          gmsMarker.icon = icon.withTintColor(style.tintColor, renderingMode: .alwaysOriginal)
        }
        gmsMarker.map = mapView
        gmsMarkersByID[marker.id] = gmsMarker
      }

      // Native clustering is MapKit-specific; marker clustering via Google Utils can be added later.
      _ = parent.shouldCluster
    }

    func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
      parent.onRegionChange(regionConfig(from: position))
    }

    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
      guard let markerID = marker.userData as? String, let tapped = markersByID[markerID] else {
        return false
      }
      parent.onMarkerTap(tapped)
      return true
    }

    private func regionConfig(from camera: GMSCameraPosition) -> MapRegionConfig {
      let latitudeDelta = 360.0 / pow(2.0, Double(camera.zoom + 1))
      let longitudeDelta = latitudeDelta
      return MapRegionConfig(
        center: camera.target,
        latitudeDelta: latitudeDelta,
        longitudeDelta: longitudeDelta
      )
    }
  }
}
