public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Certificates.V1beta1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var podCertificateRequests: KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces.PodCertificateRequests { get }
        }
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Watch.Namespaces: HTTP.Interface {}
