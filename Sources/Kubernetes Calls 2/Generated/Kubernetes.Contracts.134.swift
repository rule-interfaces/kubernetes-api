public import Kubernetes_Calls_1

extension Kubernetes.Path.Autoscaling.V2.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Autoscaling.V2.Watch {
    public var namespaces: Kubernetes.Path.Autoscaling.V2.Watch.Namespaces { .init(contract: contract) }
}
