import Foundation
import UIComponents

@MainActor
final class DependencyContainer: Sendable {
    static let shared = DependencyContainer()
    let sessionManager: SessionManager

    private init() {
        sessionManager = SessionManager()
    }

    func makeRootViewModel() -> RootViewModel {
        RootViewModel(sessionManager: sessionManager)
    }

    func makeMapExploreViewModel() -> MapExploreViewModel {
        MapExploreViewModel()
    }

    func makeWorkshopsNearbyViewModel() -> WorkshopsNearbyViewModel {
        WorkshopsNearbyViewModel.make()
    }

    func makeGarageGeneralInfoViewModel() -> GarageGeneralInfoViewModel {
        GarageGeneralInfoViewModel.make()
    }

    func makeGarageAddVehicleViewModel() -> GarageAddVehicleViewModel {
        GarageAddVehicleViewModel.make()
    }

    func makeAppointmentAdvisorSelectionViewModel(
        workshop: AppointmentWorkshopSnapshot
    ) -> AppointmentAdvisorSelectionViewModel {
        AppointmentAdvisorSelectionViewModel.make(workshop: workshop)
    }

    func makeAppointmentDateSelectionViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentDateSelectionViewModel {
        AppointmentDateSelectionViewModel.make(draft: draft)
    }

    func makeAppointmentTimeSelectionViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentTimeSelectionViewModel {
        AppointmentTimeSelectionViewModel.make(draft: draft)
    }

    func makeAppointmentBookingSummaryViewModel(
        draft: AppointmentBookingDraft
    ) -> AppointmentBookingSummaryViewModel {
        AppointmentBookingSummaryViewModel.make(draft: draft)
    }

    func makeAppointmentBookingSuccessViewModel() -> AppointmentBookingSuccessViewModel {
        AppointmentBookingSuccessViewModel.make()
    }

    func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel.make()
    }

    func makeAppointmentHistoryListViewModel() -> AppointmentHistoryListViewModel {
        AppointmentHistoryListViewModel.make()
    }

    func makeAppointmentHistoryDetailViewModel(
        detail: AppointmentHistoryDetail
    ) -> AppointmentHistoryDetailViewModel {
        AppointmentHistoryDetailViewModel.make(detail: detail)
    }

    func makeAppointmentHistoryDetailExpandedViewModel(
        detail: AppointmentHistoryDetail
    ) -> AppointmentHistoryDetailExpandedViewModel {
        AppointmentHistoryDetailExpandedViewModel.make(detail: detail)
    }

    func makeMyCouponsViewModel() -> MyCouponsViewModel {
        MyCouponsViewModel.make()
    }

    func makePromotionsBenefitsViewModel() -> PromotionsBenefitsViewModel {
        PromotionsBenefitsViewModel.make()
    }
}
