public import Kubernetes_Calls_1
import Kubernetes_Contracts_10
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource {
    public struct V1beta2: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource {
    public var v1beta2: Kubernetes.Path.Resource.V1beta2 { .init(contract: contract) }
}

extension Kubernetes.Path.Resource.V1beta2 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.resource.v1beta2.get() }
}
