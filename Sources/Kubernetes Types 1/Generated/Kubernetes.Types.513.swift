public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2CapacityRequestPolicyRange: Hashable, Sendable, JSON.Coded {
        public var min: String
        public var max: String?
        public var step: String?

        public init(min: String, max: String? = nil, step: String? = nil) {
            self.min = min
            self.max = max
            self.step = step
        }
    }
}
