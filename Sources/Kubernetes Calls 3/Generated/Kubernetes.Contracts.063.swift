public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Coordination: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var coordination: Kubernetes.Path.Coordination { .init(contract: contract) }
}

extension Kubernetes.Path.Coordination {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.coordination.get() }
}
