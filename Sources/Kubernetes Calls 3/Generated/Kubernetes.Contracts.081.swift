public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1alpha2.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination.V1alpha2.Watch {
    public var namespaces: Kubernetes.Path.Coordination.V1alpha2.Watch.Namespaces { .init(contract: contract) }
}
