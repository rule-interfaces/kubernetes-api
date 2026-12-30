public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling {
    public struct V1alpha3: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling {
    public var v1alpha3: Kubernetes.Path.Scheduling.V1alpha3 { .init(contract: contract) }
}

extension Kubernetes.Path.Scheduling.V1alpha3 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.scheduling.v1alpha3.get() }
}
