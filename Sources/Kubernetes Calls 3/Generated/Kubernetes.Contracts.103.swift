public import Kubernetes_Calls_1

extension Kubernetes.Path.Discovery.V1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Discovery.V1 {
    public var namespaces: Kubernetes.Path.Discovery.V1.Namespaces { .init(contract: contract) }
}
