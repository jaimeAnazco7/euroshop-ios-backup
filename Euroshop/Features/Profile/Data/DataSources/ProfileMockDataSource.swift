import Foundation

final class ProfileMockDataSource: Sendable {
    func fetchProfile() async -> Profile {
        try? await Task.sleep(for: .milliseconds(250))
        return Self.mockProfile
    }

    private static let mockProfile = Profile(
        id: "mock-profile-1",
        firstName: "Carlos",
        additionalName: nil,
        paternalLastName: "Hernández",
        maternalLastName: nil,
        email: "carlos.hernandez@example.com",
        phone: "+51 999 888 777",
        address: "Av. Principal 123, Lima",
        documentNumber: "12345678",
        vehicles: [],
        appointments: []
    )
}
