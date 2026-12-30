import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Core: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var core: Kubernetes.Path.Core { .init(contract: contract) }
}

extension Kubernetes.Path.Core {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIVersions { try await self.contract.core.get() }
}
