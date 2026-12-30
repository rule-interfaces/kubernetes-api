public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.RbacAuthorization {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.RbacAuthorization {
    public var v1: Kubernetes.Path.RbacAuthorization.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.RbacAuthorization.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.rbacAuthorization.v1.get() }
}
