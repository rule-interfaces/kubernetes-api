public import Kubernetes_Calls_1

extension Kubernetes.Path.Node.V1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Node.V1 {
    public var watch: Kubernetes.Path.Node.V1.Watch { .init(contract: contract) }
}
