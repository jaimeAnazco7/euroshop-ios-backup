import Foundation

protocol ProfileRepository: Sendable {
    func fetchProfile() async throws -> Profile
    func updateProfile(_ update: ProfileUpdate) async throws
}
