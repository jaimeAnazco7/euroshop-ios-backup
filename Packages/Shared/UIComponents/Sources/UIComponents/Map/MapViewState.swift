import Foundation

public enum MapViewState: Equatable {
    case loading
    case empty(message: String)
    case content
}
