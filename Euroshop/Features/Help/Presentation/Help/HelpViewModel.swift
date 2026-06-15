import Foundation
import Observation

@Observable
@MainActor
final class HelpViewModel {
    private(set) var contactOptions: [HelpContactOption] = []
    private(set) var faqItems: [HelpFaqItem] = []
    private(set) var isLoading = false
    var expandedFaqIDs: Set<String> = []

    private let getHelpContent: GetHelpContentUseCase

    init(getHelpContent: GetHelpContentUseCase) {
        self.getHelpContent = getHelpContent
    }

    func load() async {
        isLoading = true
        defer { isLoading = false }

        do {
            let content = try await getHelpContent.execute()
            contactOptions = content.contactOptions
            faqItems = content.faqItems
            if expandedFaqIDs.isEmpty, let first = faqItems.first?.id {
                expandedFaqIDs = [first]
            }
        } catch {
            contactOptions = []
            faqItems = []
        }
    }

    func toggleFaq(_ item: HelpFaqItem) {
        if expandedFaqIDs.contains(item.id) {
            expandedFaqIDs.remove(item.id)
        } else {
            expandedFaqIDs.insert(item.id)
        }
    }

    func isFaqExpanded(_ item: HelpFaqItem) -> Bool {
        expandedFaqIDs.contains(item.id)
    }

    func selectContactOption(_ option: HelpContactOption) {
        // Maquetación: navigation / dial / chat when API exists.
        _ = option
    }
}

extension HelpViewModel {
    static func make() -> HelpViewModel {
        HelpViewModel(getHelpContent: GetHelpContentUseCase(repository: HelpRepositoryImpl()))
    }
}
