public import Kubernetes_Calls_1

extension Kubernetes.Path.Batch.V1.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Batch.V1.Watch {
    public var namespaces: Kubernetes.Path.Batch.V1.Watch.Namespaces { .init(contract: contract) }
}

extension Kubernetes.Path.Batch.V1.Watch {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Batch.V1.Watch {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Batch.V1.Watch.Namespace { .init(contract: contract, namespace: namespace) }
}
