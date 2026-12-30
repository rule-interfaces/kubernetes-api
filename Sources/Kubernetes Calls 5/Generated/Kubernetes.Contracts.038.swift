public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public var watch: Kubernetes.Path.Scheduling.V1alpha3.Watch { .init(contract: contract) }
}
