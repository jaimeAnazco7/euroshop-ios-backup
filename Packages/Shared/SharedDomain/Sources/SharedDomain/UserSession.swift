public struct UserSession: Sendable, Codable {
    public let userId: String
    public let accessToken: String
    public let refreshToken: String

    public init(userId: String, accessToken: String, refreshToken: String) {
        self.userId = userId
        self.accessToken = accessToken
        self.refreshToken = refreshToken
    }
}
