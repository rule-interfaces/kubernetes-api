import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3PoolStatus: Hashable, Sendable, JSON.Coded {
        public var driver: String
        public var generation: Int64
        @Named("poolName")
        public var poolName: String
        @Named("allocatedDevices")
        public var allocatedDevices: Int32?
        @Named("availableDevices")
        public var availableDevices: Int32?
        @Named("nodeName")
        public var nodeName: String?
        @Named("partitionSummary")
        public var partitionSummary: [Kubernetes.ResourceV1alpha3PartitionTypeStatus]?
        @Named("resourceSliceCount")
        public var resourceSliceCount: Int32?
        @Named("shareableSummary")
        public var shareableSummary: Kubernetes.ResourceV1alpha3ShareableSummaryStatus?
        @Named("totalDevices")
        public var totalDevices: Int32?
        @Named("unavailableDevices")
        public var unavailableDevices: Int32?
        @Named("validationError")
        public var validationError: String?

        public init(
            driver: String,
            generation: Int64,
            poolName: String,
            allocatedDevices: Int32? = nil,
            availableDevices: Int32? = nil,
            nodeName: String? = nil,
            partitionSummary: [Kubernetes.ResourceV1alpha3PartitionTypeStatus]? = nil,
            resourceSliceCount: Int32? = nil,
            shareableSummary: Kubernetes.ResourceV1alpha3ShareableSummaryStatus? = nil,
            totalDevices: Int32? = nil,
            unavailableDevices: Int32? = nil,
            validationError: String? = nil
        ) {
            self.driver = driver
            self.generation = generation
            self.poolName = poolName
            self.allocatedDevices = allocatedDevices
            self.availableDevices = availableDevices
            self.nodeName = nodeName
            self.partitionSummary = partitionSummary
            self.resourceSliceCount = resourceSliceCount
            self.shareableSummary = shareableSummary
            self.totalDevices = totalDevices
            self.unavailableDevices = unavailableDevices
            self.validationError = validationError
        }
    }
}
