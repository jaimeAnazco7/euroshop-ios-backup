import CoreLocation
import Foundation
import MapKit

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

    public var span: MKCoordinateSpan {
        MKCoordinateSpan(latitudeDelta: latitudeDelta, longitudeDelta: longitudeDelta)
    }

    public var region: MKCoordinateRegion {
        MKCoordinateRegion(center: center, span: span)
    }

    public init(region: MKCoordinateRegion) {
        self.init(
            center: region.center,
            latitudeDelta: region.span.latitudeDelta,
            longitudeDelta: region.span.longitudeDelta
        )
    }

    public static func == (lhs: MapRegionConfig, rhs: MapRegionConfig) -> Bool {
        lhs.center.latitude == rhs.center.latitude &&
            lhs.center.longitude == rhs.center.longitude &&
            lhs.latitudeDelta == rhs.latitudeDelta &&
            lhs.longitudeDelta == rhs.longitudeDelta
    }
}
