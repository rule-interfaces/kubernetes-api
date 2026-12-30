public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct RbacAuthorization: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var rbacAuthorization: Kubernetes.Path.RbacAuthorization { .init(contract: contract) }
}

extension Kubernetes.Path.RbacAuthorization {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.rbacAuthorization.get() }
}
