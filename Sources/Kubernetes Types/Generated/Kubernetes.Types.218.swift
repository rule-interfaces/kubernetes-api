import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1ResourceSliceSpec: Hashable, Sendable, JSON.Coded {
        public var driver: String
        public var pool: Kubernetes.ResourceV1ResourcePool
        @Named("allNodes")
        public var allNodes: Bool?
        public var devices: [Kubernetes.ResourceV1Device]?
        @Named("nodeName")
        public var nodeName: String?
        @Named("nodeSelector")
        public var nodeSelector: Kubernetes.CoreV1NodeSelector?
        @Named("partitionTypeAttribute")
        public var partitionTypeAttribute: String?
        @Named("perDeviceNodeSelection")
        public var perDeviceNodeSelection: Bool?
        @Named("sharedCounters")
        public var sharedCounters: [Kubernetes.ResourceV1CounterSet]?
        @Named("skipNodeOperations")
        public var skipNodeOperations: [String]?

        public init(
            driver: String,
            pool: Kubernetes.ResourceV1ResourcePool,
            allNodes: Bool? = nil,
            devices: [Kubernetes.ResourceV1Device]? = nil,
            nodeName: String? = nil,
            nodeSelector: Kubernetes.CoreV1NodeSelector? = nil,
            partitionTypeAttribute: String? = nil,
            perDeviceNodeSelection: Bool? = nil,
            sharedCounters: [Kubernetes.ResourceV1CounterSet]? = nil,
            skipNodeOperations: [String]? = nil
        ) {
            self.driver = driver
            self.pool = pool
            self.allNodes = allNodes
            self.devices = devices
            self.nodeName = nodeName
            self.nodeSelector = nodeSelector
            self.partitionTypeAttribute = partitionTypeAttribute
            self.perDeviceNodeSelection = perDeviceNodeSelection
            self.sharedCounters = sharedCounters
            self.skipNodeOperations = skipNodeOperations
        }
    }
}
