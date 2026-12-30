import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeProjection: Hashable, Sendable, JSON.Coded {
        @Named("clusterTrustBundle")
        public var clusterTrustBundle: Kubernetes.CoreV1ClusterTrustBundleProjection?
        @Named("configMap")
        public var configMap: Kubernetes.CoreV1ConfigMapProjection?
        @Named("downwardAPI")
        public var downwardApi: Kubernetes.CoreV1DownwardAPIProjection?
        @Named("podCertificate")
        public var podCertificate: Kubernetes.CoreV1PodCertificateProjection?
        public var secret: Kubernetes.CoreV1SecretProjection?
        @Named("serviceAccountToken")
        public var serviceAccountToken: Kubernetes.CoreV1ServiceAccountTokenProjection?

        public init(
            clusterTrustBundle: Kubernetes.CoreV1ClusterTrustBundleProjection? = nil,
            configMap: Kubernetes.CoreV1ConfigMapProjection? = nil,
            downwardApi: Kubernetes.CoreV1DownwardAPIProjection? = nil,
            podCertificate: Kubernetes.CoreV1PodCertificateProjection? = nil,
            secret: Kubernetes.CoreV1SecretProjection? = nil,
            serviceAccountToken: Kubernetes.CoreV1ServiceAccountTokenProjection? = nil
        ) {
            self.clusterTrustBundle = clusterTrustBundle
            self.configMap = configMap
            self.downwardApi = downwardApi
            self.podCertificate = podCertificate
            self.secret = secret
            self.serviceAccountToken = serviceAccountToken
        }
    }
}
