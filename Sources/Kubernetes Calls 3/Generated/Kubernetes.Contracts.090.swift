public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1beta1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination.V1beta1 {
    public var namespaces: Kubernetes.Path.Coordination.V1beta1.Namespaces { .init(contract: contract) }
}
