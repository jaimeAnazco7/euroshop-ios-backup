import Foundation
import Observation

@Observable
@MainActor
final class AppointmentBookingSuccessViewModel {
    func goToMyAppointments() {
        // Navigation handled in the view via AppRouter.
    }

    static func make() -> AppointmentBookingSuccessViewModel {
        AppointmentBookingSuccessViewModel()
    }
}
