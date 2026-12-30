import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2AllocatedDeviceStatus: Hashable, Sendable, JSON.Coded {
        public var device: String
        public var driver: String
        public var pool: String
        public var conditions: [Kubernetes.MetaV1Condition]?
        public var data: JSON?
        @Named("networkData")
        public var networkData: Kubernetes.ResourceV1beta2NetworkDeviceData?
        @Named("shareID")
        public var shareId: String?

        public init(
            device: String,
            driver: String,
            pool: String,
            conditions: [Kubernetes.MetaV1Condition]? = nil,
            data: JSON? = nil,
            networkData: Kubernetes.ResourceV1beta2NetworkDeviceData? = nil,
            shareId: String? = nil
        ) {
            self.device = device
            self.driver = driver
            self.pool = pool
            self.conditions = conditions
            self.data = data
            self.networkData = networkData
            self.shareId = shareId
        }
    }
}
