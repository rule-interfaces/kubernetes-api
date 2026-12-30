public import Kubernetes_Types

extension Kubernetes.Path.Core.V1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Core.V1 {
    public var watch: Kubernetes.Path.Core.V1.Watch { .init(contract: contract) }
}
