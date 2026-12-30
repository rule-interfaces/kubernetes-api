public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct InternalApiserver: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var internalApiserver: Kubernetes.Path.InternalApiserver { .init(contract: contract) }
}

extension Kubernetes.Path.InternalApiserver {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.internalApiserver.get() }
}
