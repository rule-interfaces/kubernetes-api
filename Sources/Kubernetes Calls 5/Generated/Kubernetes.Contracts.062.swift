public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1beta1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling.V1beta1 {
    public var namespaces: Kubernetes.Path.Scheduling.V1beta1.Namespaces { .init(contract: contract) }
}
