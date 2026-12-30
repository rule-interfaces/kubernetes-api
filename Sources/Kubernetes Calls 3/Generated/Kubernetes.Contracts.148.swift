public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Lifecycle {
    public struct V1alpha1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Lifecycle {
    public var v1alpha1: Kubernetes.Path.Lifecycle.V1alpha1 { .init(contract: contract) }
}

extension Kubernetes.Path.Lifecycle.V1alpha1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.lifecycle.v1alpha1.get() }
}
