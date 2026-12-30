public import Kubernetes_Calls_1

extension Kubernetes.Path.Autoscaling.V2 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Autoscaling.V2 {
    public var watch: Kubernetes.Path.Autoscaling.V2.Watch { .init(contract: contract) }
}
