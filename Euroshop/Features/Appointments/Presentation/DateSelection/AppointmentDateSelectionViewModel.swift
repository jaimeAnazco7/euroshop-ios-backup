import Foundation
import Observation

@Observable
@MainActor
final class AppointmentDateSelectionViewModel {
    private(set) var draft: AppointmentBookingDraft
    var displayedMonth: Date
    var selectedDay: AppointmentDaySelection?

    private var calendar: Calendar {
        var cal = Calendar(identifier: .gregorian)
        cal.firstWeekday = 2
        return cal
    }

    init(draft: AppointmentBookingDraft) {
        self.draft = draft
        let day = draft.selectedDay ?? AppointmentBookingMockDefaults.selectedDay
        self.selectedDay = day
        let components = DateComponents(year: day.year, month: day.month, day: 1)
        self.displayedMonth = Calendar(identifier: .gregorian).date(from: components) ?? .now
        syncDraftDay()
    }

    var canContinue: Bool {
        selectedDay != nil
    }

    func selectDay(_ day: AppointmentDaySelection) {
        selectedDay = day
        syncDraftDay()
    }

    func showPreviousMonth() {
        guard let date = calendar.date(byAdding: .month, value: -1, to: displayedMonth) else { return }
        displayedMonth = date
    }

    func showNextMonth() {
        guard let date = calendar.date(byAdding: .month, value: 1, to: displayedMonth) else { return }
        displayedMonth = date
    }

    private func syncDraftDay() {
        draft.selectedDay = selectedDay
    }
}

extension AppointmentDateSelectionViewModel {
    static func make(draft: AppointmentBookingDraft) -> AppointmentDateSelectionViewModel {
        AppointmentDateSelectionViewModel(draft: draft)
    }
}
