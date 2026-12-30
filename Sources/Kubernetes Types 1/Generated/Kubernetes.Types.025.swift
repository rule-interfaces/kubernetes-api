import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1TokenRequestSpec: Hashable, Sendable, JSON.Coded {
        public var attestations: [String: [String]]?
        public var audiences: [String]?
        @Named("boundObjectRef")
        public var boundObjectRef: Kubernetes.AuthenticationV1BoundObjectReference?
        @Named("expirationSeconds")
        public var expirationSeconds: Int64?

        public init(attestations: [String: [String]]? = nil, audiences: [String]? = nil, boundObjectRef: Kubernetes.AuthenticationV1BoundObjectReference? = nil, expirationSeconds: Int64? = nil) {
            self.attestations = attestations
            self.audiences = audiences
            self.boundObjectRef = boundObjectRef
            self.expirationSeconds = expirationSeconds
        }
    }
}
