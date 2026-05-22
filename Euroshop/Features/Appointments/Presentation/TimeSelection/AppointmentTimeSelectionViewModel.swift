import Foundation
import Observation

@Observable
@MainActor
final class AppointmentTimeSelectionViewModel {
    private(set) var draft: AppointmentBookingDraft
    private(set) var timeSlots: [String] = []
    var selectedTimeLabel: String?

    init(draft: AppointmentBookingDraft) {
        self.draft = draft
        self.selectedTimeLabel = draft.selectedTimeLabel ?? Self.figmaDefaultTime
        syncDraftTime()
    }

    var canContinue: Bool {
        selectedTimeLabel != nil
    }

    func load() async {
        try? await Task.sleep(for: .milliseconds(150))
        timeSlots = Self.mockTimeSlots
        if selectedTimeLabel == nil {
            selectedTimeLabel = Self.figmaDefaultTime
            syncDraftTime()
        }
    }

    func selectTime(_ label: String) {
        selectedTimeLabel = label
        syncDraftTime()
    }

    func confirmBooking() {
        guard canContinue else { return }
        syncDraftTime()
    }

    private func syncDraftTime() {
        draft.selectedTimeLabel = selectedTimeLabel
    }

    private static let figmaDefaultTime = "14:00"

    private static let mockTimeSlots = [
        "09:00", "10:00", "11:20", "12:10", "13:00", "14:00",
    ]
}

extension AppointmentTimeSelectionViewModel {
    static func make(draft: AppointmentBookingDraft) -> AppointmentTimeSelectionViewModel {
        AppointmentTimeSelectionViewModel(draft: draft)
    }
}
