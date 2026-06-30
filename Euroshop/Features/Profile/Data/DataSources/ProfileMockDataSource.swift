import Foundation

final class ProfileMockDataSource: Sendable {
    func fetchProfile() async -> Profile {
        try? await Task.sleep(for: .milliseconds(250))
        return Self.mockProfile
    }

    func updateProfile(_ update: ProfileUpdate) async {
        try? await Task.sleep(for: .milliseconds(250))
        _ = update
    }

    private static let mockProfile = Profile(
        id: "mock-profile-1",
        firstName: "Carlos",
        additionalName: nil,
        paternalLastName: "Hernández",
        maternalLastName: nil,
        gender: nil,
        birthDate: nil,
        email: "carlos.hernandez@example.com",
        phone: "+51 999 888 777",
        address: "Av. Principal 123, Lima",
        documentNumber: "12345678",
        department: ProfileCatalogItem(id: "lima-dept", description: "Lima"),
        province: ProfileCatalogItem(id: "lima-prov", description: "Lima Metropolitana"),
        district: ProfileCatalogItem(id: "miraflores", description: "Miraflores"),
        vehicles: [],
        appointments: []
    )
}
