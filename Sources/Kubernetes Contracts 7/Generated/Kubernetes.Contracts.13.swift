public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Lifecycle.V1alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var evictionRequests: KubernetesContracts7.Lifecycle.V1alpha1.Watch.EvictionRequests { get }
            var evictions: KubernetesContracts7.Lifecycle.V1alpha1.Watch.Evictions { get }
            var namespaces: KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces { get }
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch: HTTP.Interface {}
