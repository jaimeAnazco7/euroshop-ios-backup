struct MasterItemResponseDTO: Decodable, Sendable {
    let id: String
    let description: String
  
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case description = "descripcion"
    }
}
