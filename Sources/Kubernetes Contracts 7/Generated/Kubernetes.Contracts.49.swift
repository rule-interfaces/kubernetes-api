public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts7.Policy.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var namespaces: KubernetesContracts7.Policy.V1.Watch.Namespaces { get }
            var podDisruptionBudgets: KubernetesContracts7.Policy.V1.Watch.PodDisruptionBudgets { get }
        }
    }
}

extension KubernetesContracts7.Policy.V1.Watch: HTTP.Interface {}
