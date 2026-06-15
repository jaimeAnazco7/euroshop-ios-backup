import CoreLocation
import Foundation

public struct MapMarker: Identifiable, Equatable {
    public let id: String
    public let coordinate: CLLocationCoordinate2D
    public let title: String?
    public let subtitle: String?
    public let metadata: [String: String]

    public init(
        id: String,
        coordinate: CLLocationCoordinate2D,
        title: String? = nil,
        subtitle: String? = nil,
        metadata: [String: String] = [:]
    ) {
        self.id = id
        self.coordinate = coordinate
        self.title = title
        self.subtitle = subtitle
        self.metadata = metadata
    }

    public static func == (lhs: MapMarker, rhs: MapMarker) -> Bool {
        lhs.id == rhs.id &&
            lhs.coordinate.latitude == rhs.coordinate.latitude &&
            lhs.coordinate.longitude == rhs.coordinate.longitude &&
            lhs.title == rhs.title &&
            lhs.subtitle == rhs.subtitle &&
            lhs.metadata == rhs.metadata
    }
}
