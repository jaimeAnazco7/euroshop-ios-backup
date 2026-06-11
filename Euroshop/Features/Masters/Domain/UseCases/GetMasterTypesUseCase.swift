struct GetMasterTypesUseCase {
    private let repository: any MastersRepository

    init(repository: any MastersRepository) {
        self.repository = repository
    }

    func execute() async throws -> [MasterType] {
        return try await repository.getTypes()
    }
}

