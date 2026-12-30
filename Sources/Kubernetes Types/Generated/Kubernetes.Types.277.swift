import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1StorageClass: Hashable, Sendable, JSON.Coded {
        public var provisioner: String
        @Named("allowVolumeExpansion")
        public var allowVolumeExpansion: Bool?
        @Named("allowedTopologies")
        public var allowedTopologies: [Kubernetes.CoreV1TopologySelectorTerm]?
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("mountOptions")
        public var mountOptions: [String]?
        public var parameters: [String: String]?
        @Named("reclaimPolicy")
        public var reclaimPolicy: String?
        @Named("volumeBindingMode")
        public var volumeBindingMode: String?

        public init(
            provisioner: String,
            allowVolumeExpansion: Bool? = nil,
            allowedTopologies: [Kubernetes.CoreV1TopologySelectorTerm]? = nil,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            mountOptions: [String]? = nil,
            parameters: [String: String]? = nil,
            reclaimPolicy: String? = nil,
            volumeBindingMode: String? = nil
        ) {
            self.provisioner = provisioner
            self.allowVolumeExpansion = allowVolumeExpansion
            self.allowedTopologies = allowedTopologies
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.mountOptions = mountOptions
            self.parameters = parameters
            self.reclaimPolicy = reclaimPolicy
            self.volumeBindingMode = volumeBindingMode
        }
    }
}
