public import Kubernetes_Calls_1

extension Kubernetes.Path.Lifecycle.V1alpha1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Lifecycle.V1alpha1 {
    public var namespaces: Kubernetes.Path.Lifecycle.V1alpha1.Namespaces { .init(contract: contract) }
}
