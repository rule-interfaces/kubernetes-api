import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesV1beta1PodCertificateRequest: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus?

        public init(
            spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
