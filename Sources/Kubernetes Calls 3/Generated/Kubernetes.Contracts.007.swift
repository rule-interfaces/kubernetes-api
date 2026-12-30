public import Kubernetes_Calls_1

extension Kubernetes.Path.Batch.V1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Batch.V1 {
    public var namespaces: Kubernetes.Path.Batch.V1.Namespaces { .init(contract: contract) }
}

extension Kubernetes.Path.Batch.V1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Batch.V1 {
    public var watch: Kubernetes.Path.Batch.V1.Watch { .init(contract: contract) }
}
