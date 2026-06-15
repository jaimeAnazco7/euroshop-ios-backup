struct GetMasterItemsUseCase {
    private let repository: any MastersRepository

    init(repository: any MastersRepository) {
        self.repository = repository
    }

    func execute(code: MastersCode) async throws -> [MasterItem] {
        let masterTypesList = try await repository.getTypes()
        guard let typeSelected = masterTypesList.first(where: { $0.description == code.rawValue }) else { throw MastersError.typeNotFound }
        return try await repository.getList(guidTypeMaster: typeSelected.id)
    }
}

