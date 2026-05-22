import Foundation
import Observation

enum AppointmentHistoryDetailAccordion: String, CaseIterable, Sendable {
    case preventiveService
    case otherServices
    case legal
}

@Observable
@MainActor
final class AppointmentHistoryDetailExpandedViewModel {
    private(set) var detail: AppointmentHistoryDetail
    var expandedSections: Set<AppointmentHistoryDetailAccordion> = []

    init(detail: AppointmentHistoryDetail) {
        self.detail = detail
    }

    func toggleSection(_ section: AppointmentHistoryDetailAccordion) {
        if expandedSections.contains(section) {
            expandedSections.remove(section)
        } else {
            expandedSections.insert(section)
        }
    }

    func isExpanded(_ section: AppointmentHistoryDetailAccordion) -> Bool {
        expandedSections.contains(section)
    }

    func bodyText(for section: AppointmentHistoryDetailAccordion) -> String {
        switch section {
        case .preventiveService:
            Copy.preventiveBody
        case .otherServices:
            Copy.otherServicesBody
        case .legal:
            Copy.legalBody
        }
    }

    private enum Copy {
        static let preventiveBody =
            "Mantenimiento preventivo según kilometraje y plan del vehículo. Incluye revisión de fluidos, filtros y puntos de seguridad."
        static let otherServicesBody =
            "Servicios adicionales solicitados en la cita. El detalle final se confirmará con el asesor en taller."
        static let legalBody =
            "Al confirmar la cita aceptas los términos del servicio y la política de cancelación de la red de talleres autorizados."
    }

    static func make(detail: AppointmentHistoryDetail) -> AppointmentHistoryDetailExpandedViewModel {
        AppointmentHistoryDetailExpandedViewModel(detail: detail)
    }
}
