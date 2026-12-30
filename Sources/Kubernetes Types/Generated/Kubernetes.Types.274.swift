import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSIStorageCapacity: Hashable, Sendable, JSON.Coded {
        @Named("storageClassName")
        public var storageClassName: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var capacity: String?
        public var kind: String?
        @Named("maximumVolumeSize")
        public var maximumVolumeSize: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("nodeTopology")
        public var nodeTopology: Kubernetes.MetaV1LabelSelector?

        public init(
            storageClassName: String,
            apiVersion: String? = nil,
            capacity: String? = nil,
            kind: String? = nil,
            maximumVolumeSize: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            nodeTopology: Kubernetes.MetaV1LabelSelector? = nil
        ) {
            self.storageClassName = storageClassName
            self.apiVersion = apiVersion
            self.capacity = capacity
            self.kind = kind
            self.maximumVolumeSize = maximumVolumeSize
            self.metadata = metadata
            self.nodeTopology = nodeTopology
        }
    }
}
