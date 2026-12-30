public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Certificates.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var certificateSigningRequests: KubernetesContracts5.Certificates.V1.Watch.CertificateSigningRequests { get }
            var clusterTrustBundles: KubernetesContracts5.Certificates.V1.Watch.ClusterTrustBundles { get }
            var namespaces: KubernetesContracts5.Certificates.V1.Watch.Namespaces { get }
            var podCertificateRequests: KubernetesContracts5.Certificates.V1.Watch.PodCertificateRequests { get }
        }
    }
}

extension KubernetesContracts5.Certificates.V1.Watch: HTTP.Interface {}
