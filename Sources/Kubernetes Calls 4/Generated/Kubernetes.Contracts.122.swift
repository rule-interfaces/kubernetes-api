public import Kubernetes_Calls_1

extension Kubernetes.Path.Resource.V1alpha3 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1alpha3 {
    public var watch: Kubernetes.Path.Resource.V1alpha3.Watch { .init(contract: contract) }
}
