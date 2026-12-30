public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Apiregistration: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var apiregistration: Kubernetes.Path.Apiregistration { .init(contract: contract) }
}

extension Kubernetes.Path.Apiregistration {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.apiregistration.get() }
}
