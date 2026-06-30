import Networking

protocol ProfileRemoteDataSourceProtocol: Sendable {
    func fetchProfile() async throws -> ProfileDetailResponseDTO
    func updateProfile(request: UpdateProfileRequestDTO) async throws -> Bool
}

final class ProfileRemoteDataSource: ProfileRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchProfile() async throws -> ProfileDetailResponseDTO {
        try await api.request(ProfileEndpoint.profile, response: ProfileDetailResponseDTO.self)
    }

    func updateProfile(request: UpdateProfileRequestDTO) async throws -> Bool {
        try await api.request(ProfileEndpoint.updateUser(request), response: Bool.self)
    }
}
