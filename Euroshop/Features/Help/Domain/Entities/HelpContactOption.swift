import Foundation

struct HelpContactOption: Identifiable, Sendable, Hashable {
    let id: String
    let kind: HelpContactOptionKind
    let title: String
    let subtitle: String
    /// Optional schedule line e.g. "De 8:30 am hasta 06:00 pm".
    let schedule: String?
    let iconAssetName: String

    var isFeatured: Bool { kind == .euroIA }
}
