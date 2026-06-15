public struct AnyEncodable: Encodable {
    private let encodeClosure: (Encoder) throws -> Void
  
    public init<T: Encodable>(_ wrapped: T) {
        encodeClosure = wrapped.encode
    }
  
    public func encode(to encoder: any Encoder) throws {
        try encodeClosure(encoder)
    }
}
