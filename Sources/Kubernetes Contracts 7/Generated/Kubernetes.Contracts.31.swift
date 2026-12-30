public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Networking.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var ingresses: KubernetesContracts7.Networking.V1.Watch.Namespaces.Ingresses { get }
            var networkPolicies: KubernetesContracts7.Networking.V1.Watch.Namespaces.NetworkPolicies { get }
        }
    }
}

extension KubernetesContracts7.Networking.V1.Watch.Namespaces: HTTP.Interface {}
