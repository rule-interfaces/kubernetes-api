public import Kubernetes_Calls_1
public import Kubernetes_Calls_4

extension Kubernetes.Path.Resource.V1beta2.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1beta2.Watch {
    public var namespaces: Kubernetes.Path.Resource.V1beta2.Watch.Namespaces { .init(contract: contract) }
}
