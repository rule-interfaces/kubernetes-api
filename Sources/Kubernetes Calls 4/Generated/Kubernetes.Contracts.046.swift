public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Policy {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Policy {
    public var v1: Kubernetes.Path.Policy.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Policy.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.policy.v1.get() }
}
