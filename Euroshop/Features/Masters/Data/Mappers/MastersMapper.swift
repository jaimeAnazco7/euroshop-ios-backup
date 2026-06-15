import Foundation

enum MastersMapper {
    static func toDomain(_ dto: MasterTypeResponseDTO) -> MasterType {
        MasterType(
            id: dto.id,
            description: dto.description
        )
    }
  
    static func toDomain(_ dto: MasterItemResponseDTO) -> MasterItem {
        MasterItem(
            id: dto.id,
            description: dto.description
        )
    }
}
