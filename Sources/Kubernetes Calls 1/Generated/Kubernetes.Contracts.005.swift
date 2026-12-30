import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Core {
    public var v1: Kubernetes.Path.Core.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Core.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.core.v1.get() }
}
