public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Apps: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var apps: Kubernetes.Path.Apps { .init(contract: contract) }
}

extension Kubernetes.Path.Apps {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.apps.get() }
}
