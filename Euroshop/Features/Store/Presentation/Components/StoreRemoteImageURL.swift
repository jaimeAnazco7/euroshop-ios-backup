import Foundation

/// Resolves accessory image paths from the API for SwiftUI `AsyncImage`.
/// Backend has not confirmed whether paths are absolute or relative — do not prefix base URL in Data/mappers.
enum StoreRemoteImageURL {
    static func url(from rawPath: String?) -> URL? {
        guard let rawPath = rawPath?.trimmingCharacters(in: .whitespacesAndNewlines),
              !rawPath.isEmpty else { return nil }
        return URL(string: rawPath)
    }
}
