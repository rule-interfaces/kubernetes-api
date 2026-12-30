import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1TokenRequest: Hashable, Sendable, JSON.Coded {
        public var audience: String?
        @Named("expirationSeconds")
        public var expirationSeconds: Int64?

        public init(audience: String? = nil, expirationSeconds: Int64? = nil) {
            self.audience = audience
            self.expirationSeconds = expirationSeconds
        }
    }
}
