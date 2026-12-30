public import Kubernetes_Calls_1

extension Kubernetes.Path.Resource.V1beta2 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1beta2 {
    public var namespaces: Kubernetes.Path.Resource.V1beta2.Namespaces { .init(contract: contract) }
}
