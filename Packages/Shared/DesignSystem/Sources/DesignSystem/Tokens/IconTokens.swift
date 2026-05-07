import SwiftUI

public struct IconTokens: Sendable {
    public let auth: Auth

    public struct Auth: Sendable {
        public let email: Image
        public let eyeOpen: Image
        public let eyeClose: Image
        public let lockCircle: Image
        public let profile: Image
    }
}

public extension IconTokens {
    static let `default` = IconTokens(
        auth: Auth(
            email:      Image("Auth/email",       bundle: .module),
            eyeOpen:    Image("Auth/eye-open",    bundle: .module),
            eyeClose:   Image("Auth/eye-close",   bundle: .module),
            lockCircle: Image("Auth/lock-circle", bundle: .module),
            profile:    Image("Auth/profile",     bundle: .module)
        )
    )
}
