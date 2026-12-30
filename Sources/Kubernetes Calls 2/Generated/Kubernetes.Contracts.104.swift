public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Authentication: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var authentication: Kubernetes.Path.Authentication { .init(contract: contract) }
}

extension Kubernetes.Path.Authentication {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.authentication.get() }
}
