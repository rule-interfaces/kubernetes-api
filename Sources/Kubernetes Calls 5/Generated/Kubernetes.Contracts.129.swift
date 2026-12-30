public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storagemigration {
    public struct V1beta1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Storagemigration {
    public var v1beta1: Kubernetes.Path.Storagemigration.V1beta1 { .init(contract: contract) }
}

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.storagemigration.v1beta1.get() }
}
