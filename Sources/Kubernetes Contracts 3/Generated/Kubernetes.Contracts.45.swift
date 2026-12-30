public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts3.Resource.V1beta2.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var resourceClaims: KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates { get }
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Watch.Namespaces: HTTP.Interface {}
