public import Kubernetes_Calls_1
import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Batch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var batch: Kubernetes.Path.Batch { .init(contract: contract) }
}

extension Kubernetes.Path.Batch {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.batch.get() }
}
