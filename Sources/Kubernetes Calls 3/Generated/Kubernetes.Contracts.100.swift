public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Discovery: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var discovery: Kubernetes.Path.Discovery { .init(contract: contract) }
}

extension Kubernetes.Path.Discovery {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.discovery.get() }
}
