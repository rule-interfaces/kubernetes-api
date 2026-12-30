public import Kubernetes_Calls_1

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public var watch: Kubernetes.Path.Storagemigration.V1beta1.Watch { .init(contract: contract) }
}
