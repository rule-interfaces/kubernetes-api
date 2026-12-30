public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Scheduling: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var scheduling: Kubernetes.Path.Scheduling { .init(contract: contract) }
}

extension Kubernetes.Path.Scheduling {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.scheduling.get() }
}
