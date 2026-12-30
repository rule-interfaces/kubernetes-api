public import Kubernetes_Calls_1

extension Kubernetes.Path.Resource.V1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1 {
    public var namespaces: Kubernetes.Path.Resource.V1.Namespaces { .init(contract: contract) }
}
