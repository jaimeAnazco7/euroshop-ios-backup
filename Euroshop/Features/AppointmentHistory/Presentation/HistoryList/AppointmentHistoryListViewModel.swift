import Foundation
import Observation

@Observable
@MainActor
final class AppointmentHistoryListViewModel {
    var selectedTab: AppointmentHistoryTab = .upcoming
    var searchQuery: String = ""
    var userFirstName: String = "Kristinne"

    private let allItems: [AppointmentHistoryItem] = [
        .figmaMockUpcoming,
    ]

    var filteredItems: [AppointmentHistoryItem] {
        let tabbed = allItems.filter { $0.isUpcoming == (selectedTab == .upcoming) }
        let query = searchQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !query.isEmpty else { return tabbed }
        return tabbed.filter { item in
            item.appointmentNumber.localizedCaseInsensitiveContains(query)
                || item.vehicleLabel.localizedCaseInsensitiveContains(query)
        }
    }

    func load() async {
        try? await Task.sleep(for: .milliseconds(120))
    }

    static func make() -> AppointmentHistoryListViewModel {
        AppointmentHistoryListViewModel()
    }
}
