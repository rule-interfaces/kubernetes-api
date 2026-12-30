public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Policy.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var podDisruptionBudgets: KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets { get }
        }
    }
}

extension KubernetesContracts7.Policy.V1.Namespaces: HTTP.Interface {}
