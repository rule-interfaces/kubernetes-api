import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2CapacityRequestPolicy: Hashable, Sendable, JSON.Coded {
        public var `default`: String?
        @Named("validRange")
        public var validRange: Kubernetes.ResourceV1beta2CapacityRequestPolicyRange?
        @Named("validValues")
        public var validValues: [String]?

        public init(default: String? = nil, validRange: Kubernetes.ResourceV1beta2CapacityRequestPolicyRange? = nil, validValues: [String]? = nil) {
            self.`default` = `default`
            self.validRange = validRange
            self.validValues = validValues
        }
    }
}
