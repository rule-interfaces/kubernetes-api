public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2NodeAllocatableResource: Hashable, Sendable, JSON.Coded {
        public var mapping: Kubernetes.ResourceV1beta2NodeAllocatableMapping?
        public var overhead: Kubernetes.ResourceV1beta2NodeAllocatableOverhead?

        public init(mapping: Kubernetes.ResourceV1beta2NodeAllocatableMapping? = nil, overhead: Kubernetes.ResourceV1beta2NodeAllocatableOverhead? = nil) {
            self.mapping = mapping
            self.overhead = overhead
        }
    }
}
