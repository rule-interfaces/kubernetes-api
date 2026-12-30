import Kubernetes_Contracts_3
public import Kubernetes_Types

extension Kubernetes.Path {
    public struct Apis: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var apis: Kubernetes.Path.Apis { .init(contract: contract) }
}

extension Kubernetes.Path.Apis {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroupList { try await self.contract.apis.get() }
}
