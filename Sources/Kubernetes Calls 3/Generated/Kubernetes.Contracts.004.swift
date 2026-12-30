public import Kubernetes_Calls_1
import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Batch {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Batch {
    public var v1: Kubernetes.Path.Batch.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Batch.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.batch.v1.get() }
}
