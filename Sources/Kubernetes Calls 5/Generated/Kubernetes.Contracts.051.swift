public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Scheduling.V1alpha3.Namespace { .init(contract: contract, namespace: namespace) }
}
