public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts2.Resource.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var resourceClaims: KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts2.Resource.V1.Watch.Namespaces.ResourceClaimTemplates { get }
        }
    }
}

extension KubernetesContracts2.Resource.V1.Watch.Namespaces: HTTP.Interface {}
