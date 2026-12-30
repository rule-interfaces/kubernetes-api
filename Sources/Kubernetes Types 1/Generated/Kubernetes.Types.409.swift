public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1NodeAllocatableResource: Hashable, Sendable, JSON.Coded {
        public var mapping: Kubernetes.ResourceV1NodeAllocatableMapping?
        public var overhead: Kubernetes.ResourceV1NodeAllocatableOverhead?

        public init(mapping: Kubernetes.ResourceV1NodeAllocatableMapping? = nil, overhead: Kubernetes.ResourceV1NodeAllocatableOverhead? = nil) {
            self.mapping = mapping
            self.overhead = overhead
        }
    }
}
