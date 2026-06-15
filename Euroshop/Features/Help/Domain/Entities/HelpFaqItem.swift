import Foundation

enum HelpFaqAnswerBlock: Sendable, Hashable {
    case paragraph(String)
    case bullet(String)
}

struct HelpFaqItem: Identifiable, Sendable, Hashable {
    let id: String
    let question: String
    let answerBlocks: [HelpFaqAnswerBlock]
}
