import Foundation

enum AppRoute: Hashable {
    case welcome
    case login
    case register
    case home
    case garage
    case garageAddVehicle
    case garageAddVehicleSuccess(vehicleId: String)
    case appointments
    case profile
    case promotions
    case discounts
    case help
    case settings
    case forgotPassword
    case forgotPasswordConfirmation(email: String)
    case resetPassword(token: String)
    /// Pushed map exploration (UIComponents map host).
    case mapExplore
    case workshopsNearby
    /// Booking wizard step 1 — advisor selection (after workshop picker).
    case appointmentBookingAdvisor(workshop: AppointmentWorkshopSnapshot)
    /// Booking wizard step 2 — date selection.
    case appointmentBookingDate(draft: AppointmentBookingDraft)
}
