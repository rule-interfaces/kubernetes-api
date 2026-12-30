public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1ExtendedResourceRequest: Hashable, Sendable, JSON.Coded {
        public var capacity: Kubernetes.ResourceV1CapacityRequirements?

        public init(capacity: Kubernetes.ResourceV1CapacityRequirements? = nil) {
            self.capacity = capacity
        }
    }
}
