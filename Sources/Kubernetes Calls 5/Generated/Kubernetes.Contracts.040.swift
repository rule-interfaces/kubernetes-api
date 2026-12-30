public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1alpha3.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Watch {
    public var namespaces: Kubernetes.Path.Scheduling.V1alpha3.Watch.Namespaces { .init(contract: contract) }
}
