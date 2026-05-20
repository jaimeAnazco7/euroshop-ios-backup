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

/// Maintenance service row for the garage maintenance tab (mock until SIMA/API).
struct GarageMaintenanceItem: Identifiable, Equatable, Sendable {
    let id: String
    /// Uppercase category line, e.g. "CAMBIO DE ACEITE Y FILTROS".
    let categoryLabel: String
    /// Primary title, e.g. "Preventivo" / "Adicional".
    let title: String
    let scheduleButtonLabel: String
    /// White glyph inside the dark circle (`GarageMaintenanceIcon*`).
    let iconAssetName: String
}

/// Vehicle plus general-info payload for `GarageGeneralInfoView`.
struct GarageOverview: Equatable, Sendable {
    let vehicle: Vehicle
    let infoCards: [GarageInfoCard]
    let maintenanceItems: [GarageMaintenanceItem]
    let lastMileageTitle: String
    let lastMileageValue: String
}
