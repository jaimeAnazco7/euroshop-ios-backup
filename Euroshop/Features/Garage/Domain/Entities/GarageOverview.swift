import Foundation

/// General-information cards for the garage screen (mock until SIMA/API).
struct GarageInfoCard: Identifiable, Equatable, Sendable {
    let id: String
    let title: String
    let subtitle: String
    /// e.g. "Vigente", "Activa"; nil when the card has no status chip.
    let statusLabel: String?
    let iconAssetName: String
}

/// Vehicle plus general-info payload for `GarageGeneralInfoView`.
struct GarageOverview: Equatable, Sendable {
    let vehicle: Vehicle
    let infoCards: [GarageInfoCard]
    let lastMileageTitle: String
    let lastMileageValue: String
}
