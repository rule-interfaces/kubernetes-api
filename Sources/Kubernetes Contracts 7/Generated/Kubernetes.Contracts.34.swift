public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Networking.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var ingressClasses: KubernetesContracts7.Networking.V1.Watch.IngressClasses { get }
            var ingresses: KubernetesContracts7.Networking.V1.Watch.Ingresses { get }
            var ipAddresses: KubernetesContracts7.Networking.V1.Watch.IpAddresses { get }
            var namespaces: KubernetesContracts7.Networking.V1.Watch.Namespaces { get }
            var networkPolicies: KubernetesContracts7.Networking.V1.Watch.NetworkPolicies { get }
            var serviceCidrs: KubernetesContracts7.Networking.V1.Watch.ServiceCidrs { get }
        }
    }
}

extension KubernetesContracts7.Networking.V1.Watch: HTTP.Interface {}
