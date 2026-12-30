public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Storagemigration: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var storagemigration: Kubernetes.Path.Storagemigration { .init(contract: contract) }
}

extension Kubernetes.Path.Storagemigration {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.storagemigration.get() }
}
