public import Kubernetes_Calls_1
import Kubernetes_Contracts_10
import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource {
    public struct V1alpha3: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource {
    public var v1alpha3: Kubernetes.Path.Resource.V1alpha3 { .init(contract: contract) }
}

extension Kubernetes.Path.Resource.V1alpha3 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.resource.v1alpha3.get() }
}
