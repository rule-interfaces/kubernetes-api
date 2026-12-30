import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ServiceAccountTokenProjection: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var audience: String?
        @Named("expirationSeconds")
        public var expirationSeconds: Int64?
        public var user: Int64?

        public init(path: String, audience: String? = nil, expirationSeconds: Int64? = nil, user: Int64? = nil) {
            self.path = path
            self.audience = audience
            self.expirationSeconds = expirationSeconds
            self.user = user
        }
    }
}
