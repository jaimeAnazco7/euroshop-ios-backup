import Foundation

struct HelpContent: Sendable, Hashable {
    let contactOptions: [HelpContactOption]
    let faqItems: [HelpFaqItem]
}
