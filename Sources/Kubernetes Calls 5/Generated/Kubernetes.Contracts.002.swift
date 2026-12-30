public import Kubernetes_Calls_1
public import Kubernetes_Calls_4

extension Kubernetes.Path.Resource.V1beta2 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1beta2 {
    public var watch: Kubernetes.Path.Resource.V1beta2.Watch { .init(contract: contract) }
}
