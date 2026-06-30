import Foundation
import Networking

final class ProfileRepositoryImpl: ProfileRepository, @unchecked Sendable {
    private let remoteDataSource: (any ProfileRemoteDataSourceProtocol)?
    private let mockDataSource: ProfileMockDataSource

    init(remoteDataSource: any ProfileRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
        self.mockDataSource = ProfileMockDataSource()
    }

    private init(mockOnly: Bool) {
        self.remoteDataSource = nil
        self.mockDataSource = ProfileMockDataSource()
        _ = mockOnly
    }

    static var preview: ProfileRepositoryImpl {
        ProfileRepositoryImpl(mockOnly: true)
    }

    func fetchProfile() async throws -> Profile {
        if let remoteDataSource {
            return try await fetchFromRemote(remoteDataSource)
        }
        return await mockDataSource.fetchProfile()
    }

    func updateProfile(_ update: ProfileUpdate) async throws {
        if let remoteDataSource {
            return try await updateOnRemote(remoteDataSource, update: update)
        }
        await mockDataSource.updateProfile(update)
    }

    private func updateOnRemote(
        _ remote: any ProfileRemoteDataSourceProtocol,
        update: ProfileUpdate
    ) async throws {
        do {
            let request = ProfileMapper.toUpdateDTO(update)
            let success = try await remote.updateProfile(request: request)
            guard success else {
                throw ProfileError.unknown("No se pudo actualizar el perfil.")
            }
        } catch let error as NetworkError {
            throw ProfileErrorMapper.map(error, fallbackMessage: "No se pudo actualizar el perfil.")
        }
    }

    private func fetchFromRemote(
        _ remote: any ProfileRemoteDataSourceProtocol
    ) async throws -> Profile {
        do {
            let dto = try await remote.fetchProfile()
            guard let profile = ProfileMapper.toDomain(dto) else {
                throw ProfileError.unknown("No se pudo interpretar el perfil.")
            }
            return profile
        } catch let error as NetworkError {
            throw ProfileErrorMapper.map(error, fallbackMessage: "No se pudo cargar el perfil.")
        }
    }
}
