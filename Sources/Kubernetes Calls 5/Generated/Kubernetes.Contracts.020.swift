public import Kubernetes_Calls_1
public import Kubernetes_Calls_4

extension Kubernetes.Path.Resource.V1beta2 {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Resource.V1beta2 {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Resource.V1beta2.Namespace { .init(contract: contract, namespace: namespace) }
}
