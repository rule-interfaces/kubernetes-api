public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1CapacityRequirements: Hashable, Sendable, JSON.Coded {
        public var requests: [String: String]?

        public init(requests: [String: String]? = nil) {
            self.requests = requests
        }
    }
}
