public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Policy: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var policy: Kubernetes.Path.Policy { .init(contract: contract) }
}

extension Kubernetes.Path.Policy {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.policy.get() }
}
