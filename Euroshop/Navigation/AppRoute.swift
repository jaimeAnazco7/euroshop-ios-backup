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
    case appointmentHistoryDetail(detail: AppointmentHistoryDetail)
    case appointmentHistoryDetailExpanded(detail: AppointmentHistoryDetail)
    case profile
    case promotions
    case store
    case storeAccessoryDetail(accessoryId: String)
    case storeCheckout(accessoryId: String)
    case storeCheckoutSelectCoupon(accessoryId: String, discountCode: String, appliedDiscount: Double)
    case storeCheckoutSuccess(accessoryId: String, appliedDiscount: Double)
    case storeCheckoutSuccessDetail(accessoryId: String, appliedDiscount: Double)
    case storeCheckoutFailure(accessoryId: String)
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
    /// Booking wizard step 3 — time selection.
    case appointmentBookingTime(draft: AppointmentBookingDraft)
    /// Booking summary before confirmation.
    case appointmentBookingSummary(draft: AppointmentBookingDraft)
    /// Booking confirmed — success state.
    case appointmentBookingSuccess
}
