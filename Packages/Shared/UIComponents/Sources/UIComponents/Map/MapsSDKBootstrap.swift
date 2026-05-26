import Foundation
import GoogleMaps

/// Initializes the Google Maps SDK for iOS. Call once at app launch before any map view is created.
public enum MapsSDKBootstrap {
  private static var isConfigured = false

  public static func configure(apiKey: String) {
    let trimmed = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty, !isConfigured else { return }
    GMSServices.provideAPIKey(trimmed)
    isConfigured = true
  }
}
