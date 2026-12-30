public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Apps {
    public var v1: Kubernetes.Path.Apps.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Apps.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.apps.v1.get() }
}
