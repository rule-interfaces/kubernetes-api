public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1beta1 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Scheduling.V1beta1 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Scheduling.V1beta1.Namespace { .init(contract: contract, namespace: namespace) }
}
