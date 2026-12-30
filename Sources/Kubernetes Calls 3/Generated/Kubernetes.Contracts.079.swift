public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1alpha2 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination.V1alpha2 {
    public var watch: Kubernetes.Path.Coordination.V1alpha2.Watch { .init(contract: contract) }
}
