import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyV1Eviction: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("deleteOptions")
        public var deleteOptions: Kubernetes.MetaV1DeleteOptions?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(apiVersion: String? = nil, deleteOptions: Kubernetes.MetaV1DeleteOptions? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.apiVersion = apiVersion
            self.deleteOptions = deleteOptions
            self.kind = kind
            self.metadata = metadata
        }
    }
}
