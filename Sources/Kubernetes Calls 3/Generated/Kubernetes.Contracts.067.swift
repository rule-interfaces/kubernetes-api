public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination.V1 {
    public var watch: Kubernetes.Path.Coordination.V1.Watch { .init(contract: contract) }
}
