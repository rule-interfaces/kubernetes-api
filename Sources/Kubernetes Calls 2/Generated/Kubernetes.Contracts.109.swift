public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Authorization {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Authorization {
    public var v1: Kubernetes.Path.Authorization.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Authorization.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.authorization.v1.get() }
}
