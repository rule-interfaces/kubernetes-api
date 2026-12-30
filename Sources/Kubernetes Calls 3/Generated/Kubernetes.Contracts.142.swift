public import Kubernetes_Calls_1

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public var watch: Kubernetes.Path.InternalApiserver.V1alpha1.Watch { .init(contract: contract) }
}
