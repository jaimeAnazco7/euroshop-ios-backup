import Foundation

extension Profile {
    var displayName: String {
        let parts = ([firstName] + [additionalName, paternalLastName, maternalLastName].compactMap { $0 })
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
        return parts.isEmpty ? "Usuario" : parts.joined(separator: " ")
    }
}
