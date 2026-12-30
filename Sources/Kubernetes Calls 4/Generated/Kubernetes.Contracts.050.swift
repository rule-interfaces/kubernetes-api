public import Kubernetes_Calls_1

extension Kubernetes.Path.Policy.V1.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Policy.V1.Watch {
    public var namespaces: Kubernetes.Path.Policy.V1.Watch.Namespaces { .init(contract: contract) }
}
