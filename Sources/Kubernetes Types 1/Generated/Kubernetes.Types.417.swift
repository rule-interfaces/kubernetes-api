import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceConstraint: Hashable, Sendable, JSON.Coded {
        @Named("distinctAttribute")
        public var distinctAttribute: String?
        @Named("matchAttribute")
        public var matchAttribute: String?
        public var requests: [String]?

        public init(distinctAttribute: String? = nil, matchAttribute: String? = nil, requests: [String]? = nil) {
            self.distinctAttribute = distinctAttribute
            self.matchAttribute = matchAttribute
            self.requests = requests
        }
    }
}
