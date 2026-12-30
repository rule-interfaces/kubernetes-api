import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiserverinternalV1alpha1StorageVersion: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var spec: JSON?
        public var status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus?

        public init(metadata: Kubernetes.MetaV1ObjectMeta, apiVersion: String? = nil, kind: String? = nil, spec: JSON? = nil, status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil) {
            self.metadata = metadata
            self.apiVersion = apiVersion
            self.kind = kind
            self.spec = spec
            self.status = status
        }
    }
}
