import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ResourcePool: Hashable, Sendable, JSON.Coded {
        public var generation: Int64
        public var name: String
        @Named("resourceSliceCount")
        public var resourceSliceCount: Int64

        public init(generation: Int64, name: String, resourceSliceCount: Int64) {
            self.generation = generation
            self.name = name
            self.resourceSliceCount = resourceSliceCount
        }
    }
}
