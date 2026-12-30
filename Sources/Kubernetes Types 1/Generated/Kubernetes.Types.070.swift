import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1beta1ClusterTrustBundle: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.CertificatesV1beta1ClusterTrustBundleSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(spec: Kubernetes.CertificatesV1beta1ClusterTrustBundleSpec, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}
