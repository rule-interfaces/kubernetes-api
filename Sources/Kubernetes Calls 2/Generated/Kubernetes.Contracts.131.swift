public import Kubernetes_Calls_1

extension Kubernetes.Path.Autoscaling.V2 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Autoscaling.V2 {
    public var namespaces: Kubernetes.Path.Autoscaling.V2.Namespaces { .init(contract: contract) }
}
