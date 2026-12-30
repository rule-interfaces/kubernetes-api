import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSINodeDriver: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("nodeID")
        public var nodeId: String
        public var allocatable: Kubernetes.StorageV1VolumeNodeResources?
        @Named("topologyKeys")
        public var topologyKeys: [String]?

        public init(name: String, nodeId: String, allocatable: Kubernetes.StorageV1VolumeNodeResources? = nil, topologyKeys: [String]? = nil) {
            self.name = name
            self.nodeId = nodeId
            self.allocatable = allocatable
            self.topologyKeys = topologyKeys
        }
    }
}
