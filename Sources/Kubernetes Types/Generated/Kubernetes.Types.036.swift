import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeStatus: Hashable, Sendable, JSON.Coded {
        public var addresses: [Kubernetes.CoreV1NodeAddress]?
        public var allocatable: [String: String]?
        public var capacity: [String: String]?
        public var conditions: [Kubernetes.CoreV1NodeCondition]?
        public var config: Kubernetes.CoreV1NodeConfigStatus?
        @Named("daemonEndpoints")
        public var daemonEndpoints: Kubernetes.CoreV1NodeDaemonEndpoints?
        @Named("declaredFeatures")
        public var declaredFeatures: [String]?
        public var features: Kubernetes.CoreV1NodeFeatures?
        public var images: [Kubernetes.CoreV1ContainerImage]?
        @Named("nodeInfo")
        public var nodeInfo: Kubernetes.CoreV1NodeSystemInfo?
        public var phase: String?
        @Named("runtimeHandlers")
        public var runtimeHandlers: [Kubernetes.CoreV1NodeRuntimeHandler]?
        @Named("volumesAttached")
        public var volumesAttached: [Kubernetes.CoreV1AttachedVolume]?
        @Named("volumesInUse")
        public var volumesInUse: [String]?

        @inline(never)
        public init(
            addresses: [Kubernetes.CoreV1NodeAddress]? = nil,
            allocatable: [String: String]? = nil,
            capacity: [String: String]? = nil,
            conditions: [Kubernetes.CoreV1NodeCondition]? = nil,
            config: Kubernetes.CoreV1NodeConfigStatus? = nil,
            daemonEndpoints: Kubernetes.CoreV1NodeDaemonEndpoints? = nil,
            declaredFeatures: [String]? = nil,
            features: Kubernetes.CoreV1NodeFeatures? = nil,
            images: [Kubernetes.CoreV1ContainerImage]? = nil,
            nodeInfo: Kubernetes.CoreV1NodeSystemInfo? = nil,
            phase: String? = nil,
            runtimeHandlers: [Kubernetes.CoreV1NodeRuntimeHandler]? = nil,
            volumesAttached: [Kubernetes.CoreV1AttachedVolume]? = nil,
            volumesInUse: [String]? = nil
        ) {
            self.addresses = addresses
            self.allocatable = allocatable
            self.capacity = capacity
            self.conditions = conditions
            self.config = config
            self.daemonEndpoints = daemonEndpoints
            self.declaredFeatures = declaredFeatures
            self.features = features
            self.images = images
            self.nodeInfo = nodeInfo
            self.phase = phase
            self.runtimeHandlers = runtimeHandlers
            self.volumesAttached = volumesAttached
            self.volumesInUse = volumesInUse
        }
    }
}
