public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apiregistration {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Apiregistration {
    public var v1: Kubernetes.Path.Apiregistration.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Apiregistration.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.apiregistration.v1.get() }
}
