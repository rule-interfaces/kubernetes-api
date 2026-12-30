public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ExtendedResourceRequest: Hashable, Sendable, JSON.Coded {
        public var capacity: Kubernetes.ResourceV1beta2CapacityRequirements?

        public init(capacity: Kubernetes.ResourceV1beta2CapacityRequirements? = nil) {
            self.capacity = capacity
        }
    }
}
