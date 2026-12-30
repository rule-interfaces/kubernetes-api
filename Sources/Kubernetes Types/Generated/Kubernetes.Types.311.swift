import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1Device: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("allNodes")
        public var allNodes: Bool?
        @Named("allowMultipleAllocations")
        public var allowMultipleAllocations: Bool?
        public var attributes: [String: Kubernetes.ResourceV1DeviceAttribute]?
        @Named("bindingConditions")
        public var bindingConditions: [String]?
        @Named("bindingFailureConditions")
        public var bindingFailureConditions: [String]?
        @Named("bindsToNode")
        public var bindsToNode: Bool?
        public var capacity: [String: Kubernetes.ResourceV1DeviceCapacity]?
        @Named("consumesCounters")
        public var consumesCounters: [Kubernetes.ResourceV1DeviceCounterConsumption]?
        @Named("nodeAllocatableResources")
        public var nodeAllocatableResources: [String: Kubernetes.ResourceV1NodeAllocatableResource]?
        @Named("nodeName")
        public var nodeName: String?
        @Named("nodeSelector")
        public var nodeSelector: Kubernetes.CoreV1NodeSelector?
        public var taints: [Kubernetes.ResourceV1DeviceTaint]?

        public init(
            name: String,
            allNodes: Bool? = nil,
            allowMultipleAllocations: Bool? = nil,
            attributes: [String: Kubernetes.ResourceV1DeviceAttribute]? = nil,
            bindingConditions: [String]? = nil,
            bindingFailureConditions: [String]? = nil,
            bindsToNode: Bool? = nil,
            capacity: [String: Kubernetes.ResourceV1DeviceCapacity]? = nil,
            consumesCounters: [Kubernetes.ResourceV1DeviceCounterConsumption]? = nil,
            nodeAllocatableResources: [String: Kubernetes.ResourceV1NodeAllocatableResource]? = nil,
            nodeName: String? = nil,
            nodeSelector: Kubernetes.CoreV1NodeSelector? = nil,
            taints: [Kubernetes.ResourceV1DeviceTaint]? = nil
        ) {
            self.name = name
            self.allNodes = allNodes
            self.allowMultipleAllocations = allowMultipleAllocations
            self.attributes = attributes
            self.bindingConditions = bindingConditions
            self.bindingFailureConditions = bindingFailureConditions
            self.bindsToNode = bindsToNode
            self.capacity = capacity
            self.consumesCounters = consumesCounters
            self.nodeAllocatableResources = nodeAllocatableResources
            self.nodeName = nodeName
            self.nodeSelector = nodeSelector
            self.taints = taints
        }
    }
}
