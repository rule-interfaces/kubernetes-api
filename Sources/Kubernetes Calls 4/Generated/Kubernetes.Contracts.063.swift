public import Kubernetes_Calls_1

extension Kubernetes.Path.RbacAuthorization.V1 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.RbacAuthorization.V1 {
    public var namespaces: Kubernetes.Path.RbacAuthorization.V1.Namespaces { .init(contract: contract) }
}
