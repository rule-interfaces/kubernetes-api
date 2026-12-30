public import Kubernetes_Calls_1

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public var namespaces: Kubernetes.Path.Scheduling.V1alpha3.Namespaces { .init(contract: contract) }
}
