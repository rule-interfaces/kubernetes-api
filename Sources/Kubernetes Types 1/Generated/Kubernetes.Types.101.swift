import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3ResourcePoolStatusRequestSpec: Hashable, Sendable, JSON.Coded {
        public var driver: String
        @Named("defaultPartitionTypeAttribute")
        public var defaultPartitionTypeAttribute: String?
        public var limit: Int32?
        @Named("poolName")
        public var poolName: String?

        public init(driver: String, defaultPartitionTypeAttribute: String? = nil, limit: Int32? = nil, poolName: String? = nil) {
            self.driver = driver
            self.defaultPartitionTypeAttribute = defaultPartitionTypeAttribute
            self.limit = limit
            self.poolName = poolName
        }
    }
}
