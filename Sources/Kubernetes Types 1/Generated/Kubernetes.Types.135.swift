public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceRequirements: Hashable, Sendable, JSON.Coded {
        public var claims: [Kubernetes.CoreV1ResourceClaim]?
        public var limits: [String: String]?
        public var requests: [String: String]?

        public init(claims: [Kubernetes.CoreV1ResourceClaim]? = nil, limits: [String: String]? = nil, requests: [String: String]? = nil) {
            self.claims = claims
            self.limits = limits
            self.requests = requests
        }
    }
}
