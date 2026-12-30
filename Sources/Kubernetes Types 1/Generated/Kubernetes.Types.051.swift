public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1TokenReviewStatus: Hashable, Sendable, JSON.Coded {
        public var audiences: [String]?
        public var authenticated: Bool?
        public var error: String?
        public var user: Kubernetes.AuthenticationV1UserInfo?

        public init(audiences: [String]? = nil, authenticated: Bool? = nil, error: String? = nil, user: Kubernetes.AuthenticationV1UserInfo? = nil) {
            self.audiences = audiences
            self.authenticated = authenticated
            self.error = error
            self.user = user
        }
    }
}
