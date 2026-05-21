import Foundation
import Observation

@Observable
@MainActor
final class AppointmentAdvisorSelectionViewModel {
    let workshop: AppointmentWorkshopSnapshot

    private(set) var advisors: [AppointmentAdvisor] = []
    private(set) var isLoaded = false
    var selectedAdvisorId: String?

    private let getAdvisorsUseCase: GetAppointmentAdvisorsUseCase

    init(
        workshop: AppointmentWorkshopSnapshot,
        getAdvisorsUseCase: GetAppointmentAdvisorsUseCase
    ) {
        self.workshop = workshop
        self.getAdvisorsUseCase = getAdvisorsUseCase
    }

    var canContinue: Bool {
        selectedAdvisorId != nil
    }

    var draft: AppointmentBookingDraft {
        AppointmentBookingDraft(workshop: workshop, selectedAdvisorId: selectedAdvisorId)
    }

    func load() async {
        guard let list = try? await getAdvisorsUseCase.execute(workshopId: workshop.id), !list.isEmpty else {
            return
        }
        advisors = list
        isLoaded = true
    }

    func selectAdvisor(_ advisor: AppointmentAdvisor) {
        selectedAdvisorId = advisor.id
    }

    /// Step 2 (date) — wired when `pantalla_agendar_cita_02` is implemented.
    func continueToNextStep() {
        guard canContinue else { return }
    }
}

extension AppointmentAdvisorSelectionViewModel {
    static func make(workshop: AppointmentWorkshopSnapshot) -> AppointmentAdvisorSelectionViewModel {
        let repository = AppointmentBookingRepositoryImpl()
        let useCase = GetAppointmentAdvisorsUseCase(repository: repository)
        return AppointmentAdvisorSelectionViewModel(workshop: workshop, getAdvisorsUseCase: useCase)
    }
}
