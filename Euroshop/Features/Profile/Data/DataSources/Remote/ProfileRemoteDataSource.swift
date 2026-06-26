import Networking

protocol ProfileRemoteDataSourceProtocol: Sendable {
    func fetchProfile() async throws -> ProfileDetailResponseDTO
}

final class ProfileRemoteDataSource: ProfileRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient

    init(api: APIClient) {
        self.api = api
    }

    func fetchProfile() async throws -> ProfileDetailResponseDTO {
        try await api.request(ProfileEndpoint.profile, response: ProfileDetailResponseDTO.self)
    }
}
