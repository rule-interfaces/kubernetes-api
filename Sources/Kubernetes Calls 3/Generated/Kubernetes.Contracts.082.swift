public import Kubernetes_Calls_1

extension Kubernetes.Path.Coordination.V1alpha2.Watch {
    public struct Namespace: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Coordination.V1alpha2.Watch {
    public func namespace(_ namespace: String) -> Kubernetes.Path.Coordination.V1alpha2.Watch.Namespace { .init(contract: contract, namespace: namespace) }
}
