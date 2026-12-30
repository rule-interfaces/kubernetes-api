public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Lifecycle: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var lifecycle: Kubernetes.Path.Lifecycle { .init(contract: contract) }
}

extension Kubernetes.Path.Lifecycle {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.lifecycle.get() }
}
