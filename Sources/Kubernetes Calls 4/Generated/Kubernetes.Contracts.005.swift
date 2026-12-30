public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Networking: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var networking: Kubernetes.Path.Networking { .init(contract: contract) }
}

extension Kubernetes.Path.Networking {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.networking.get() }
}
