protocol MastersRepository: Sendable {
    func getTypes() async throws -> [MasterType]
    func getList(guidTypeMaster: String) async throws -> [MasterItem]
}
