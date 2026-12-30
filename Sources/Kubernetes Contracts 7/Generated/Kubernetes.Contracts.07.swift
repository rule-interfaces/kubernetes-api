public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Lifecycle.V1alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var evictionRequests: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests { get }
            var evictions: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions { get }
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces: HTTP.Interface {}
