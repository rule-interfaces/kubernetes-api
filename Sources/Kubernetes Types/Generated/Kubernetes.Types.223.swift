import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3ResourcePoolStatusRequestStatus: Hashable, Sendable, JSON.Coded {
        @Named("poolCount")
        public var poolCount: Int32
        public var conditions: [Kubernetes.MetaV1Condition]?
        public var pools: [Kubernetes.ResourceV1alpha3PoolStatus]?

        public init(poolCount: Int32, conditions: [Kubernetes.MetaV1Condition]? = nil, pools: [Kubernetes.ResourceV1alpha3PoolStatus]? = nil) {
            self.poolCount = poolCount
            self.conditions = conditions
            self.pools = pools
        }
    }
}
