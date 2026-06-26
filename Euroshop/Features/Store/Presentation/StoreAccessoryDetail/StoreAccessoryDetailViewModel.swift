import Foundation
import Observation
#if canImport(UIKit)
import UIKit
#endif

@Observable
@MainActor
final class StoreAccessoryDetailViewModel {
    enum GalleryItem: Identifiable, Hashable {
        case remote(URL)
        case asset(String)

        var id: String {
            switch self {
            case .remote(let url):
                return url.absoluteString
            case .asset(let name):
                return name
            }
        }
    }

    private(set) var accessory: Accessory?
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    var selectedGalleryIndex = 0

    let accessoryId: String
    private let getAccessoryDetail: GetAccessoryDetailUseCase

    init(accessoryId: String, getAccessoryDetail: GetAccessoryDetailUseCase) {
        self.accessoryId = accessoryId
        self.getAccessoryDetail = getAccessoryDetail
    }

    func load() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            accessory = try await getAccessoryDetail.execute(id: accessoryId)
            selectedGalleryIndex = 0
        } catch {
            accessory = nil
            errorMessage = (error as? LocalizedError)?.errorDescription
                ?? "No se pudo cargar el detalle del accesorio."
        }
    }

    var galleryItems: [GalleryItem] {
        guard let accessory else { return [] }

        if !accessory.imagePaths.isEmpty {
            return accessory.imagePaths.compactMap { path in
                StoreRemoteImageURL.url(from: path).map { .remote($0) }
            }
        }

        return AccessoryMockDefaults.detailGalleryAssetNames
            .filter { UIImage(named: $0) != nil }
            .map { .asset($0) }
    }
}

extension StoreAccessoryDetailViewModel {
    static func make(accessoryId: String, repository: AccessoryRepository) -> StoreAccessoryDetailViewModel {
        StoreAccessoryDetailViewModel(
            accessoryId: accessoryId,
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: repository)
        )
    }

    static func preview() -> StoreAccessoryDetailViewModel {
        StoreAccessoryDetailViewModel(
            accessoryId: "mock-accessory-2",
            getAccessoryDetail: GetAccessoryDetailUseCase(repository: AccessoryRepositoryImpl.preview)
        )
    }
}
