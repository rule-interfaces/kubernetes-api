public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Discovery {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Discovery {
    public var v1: Kubernetes.Path.Discovery.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Discovery.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.discovery.v1.get() }
}
