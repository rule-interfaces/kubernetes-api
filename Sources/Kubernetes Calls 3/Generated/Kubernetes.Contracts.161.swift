public import Kubernetes_Calls_1

extension Kubernetes.Path.Lifecycle.V1alpha1 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Lifecycle.V1alpha1 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Lifecycle.V1alpha1.Namespace { .init(contract: contract, namespace: namespace) }
}
