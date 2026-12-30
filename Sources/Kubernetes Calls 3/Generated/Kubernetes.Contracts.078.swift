public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1alpha2 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination.V1alpha2 {
    public var namespaces: Kubernetes.Path.Coordination.V1alpha2.Namespaces { .init(contract: contract) }
}
