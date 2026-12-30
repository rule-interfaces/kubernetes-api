import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceRequestAllocationResult: Hashable, Sendable, JSON.Coded {
        public var device: String
        public var driver: String
        public var pool: String
        public var request: String
        @Named("adminAccess")
        public var adminAccess: Bool?
        @Named("bindingConditions")
        public var bindingConditions: [String]?
        @Named("bindingFailureConditions")
        public var bindingFailureConditions: [String]?
        @Named("consumedCapacity")
        public var consumedCapacity: [String: String]?
        @Named("consumedCounters")
        public var consumedCounters: [Kubernetes.ResourceV1beta2CounterSetConsumption]?
        @Named("shareID")
        public var shareId: String?
        @Named("skipNodeOperations")
        public var skipNodeOperations: [String]?
        public var tolerations: [Kubernetes.ResourceV1beta2DeviceToleration]?

        public init(
            device: String,
            driver: String,
            pool: String,
            request: String,
            adminAccess: Bool? = nil,
            bindingConditions: [String]? = nil,
            bindingFailureConditions: [String]? = nil,
            consumedCapacity: [String: String]? = nil,
            consumedCounters: [Kubernetes.ResourceV1beta2CounterSetConsumption]? = nil,
            shareId: String? = nil,
            skipNodeOperations: [String]? = nil,
            tolerations: [Kubernetes.ResourceV1beta2DeviceToleration]? = nil
        ) {
            self.device = device
            self.driver = driver
            self.pool = pool
            self.request = request
            self.adminAccess = adminAccess
            self.bindingConditions = bindingConditions
            self.bindingFailureConditions = bindingFailureConditions
            self.consumedCapacity = consumedCapacity
            self.consumedCounters = consumedCounters
            self.shareId = shareId
            self.skipNodeOperations = skipNodeOperations
            self.tolerations = tolerations
        }
    }
}
