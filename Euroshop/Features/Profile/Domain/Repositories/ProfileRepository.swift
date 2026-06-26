import Foundation

protocol ProfileRepository: Sendable {
    func fetchProfile() async throws -> Profile
}
