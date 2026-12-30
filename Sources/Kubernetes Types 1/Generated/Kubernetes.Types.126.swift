public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeResourceRequirements: Hashable, Sendable, JSON.Coded {
        public var limits: [String: String]?
        public var requests: [String: String]?

        public init(limits: [String: String]? = nil, requests: [String: String]? = nil) {
            self.limits = limits
            self.requests = requests
        }
    }
}
