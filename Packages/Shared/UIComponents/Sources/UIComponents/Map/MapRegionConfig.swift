import CoreLocation
import Foundation

public struct MapRegionConfig: Equatable {
  public let center: CLLocationCoordinate2D
  public let latitudeDelta: CLLocationDegrees
  public let longitudeDelta: CLLocationDegrees

  public init(
    center: CLLocationCoordinate2D,
    latitudeDelta: CLLocationDegrees,
    longitudeDelta: CLLocationDegrees
  ) {
    self.center = center
    self.latitudeDelta = latitudeDelta
    self.longitudeDelta = longitudeDelta
  }

  /// Approximate Google Maps zoom level from the latitude span (used by the map provider wrapper).
  public var googleMapsZoom: Float {
    let latDelta = max(latitudeDelta, 0.001)
    let zoom = log2(360.0 / latDelta) - 1.0
    return Float(max(1.0, min(zoom, 21.0)))
  }

  public static func == (lhs: MapRegionConfig, rhs: MapRegionConfig) -> Bool {
    lhs.center.latitude == rhs.center.latitude &&
      lhs.center.longitude == rhs.center.longitude &&
      lhs.latitudeDelta == rhs.latitudeDelta &&
      lhs.longitudeDelta == rhs.longitudeDelta
  }
}
