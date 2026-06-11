import Networking

final class MastersRepositoryImpl: MastersRepository, @unchecked Sendable {
    private let remoteDataSource: any MastersRemoteDataSourceProtocol

    init(remoteDataSource: any MastersRemoteDataSourceProtocol) {
        self.remoteDataSource = remoteDataSource
    }

    func getTypes() async throws -> [MasterType] {
        do {
            let responseDTO = try await remoteDataSource.getTypes()
            return responseDTO.map{ MastersMapper.toDomain($0) }
        } catch let error as NetworkError {
            debugPrint(error)
            throw MastersErrorMapper.map(error)
        }
    }

    func getList(guidTypeMaster: String) async throws -> [MasterItem] {
      do {
          let responseDTO = try await remoteDataSource.getList(guidTypeMaster: guidTypeMaster)
          return responseDTO.map{ MastersMapper.toDomain($0) }
      } catch let error as NetworkError {
          debugPrint(error)
          throw MastersErrorMapper.map(error)
      }
    }
}
