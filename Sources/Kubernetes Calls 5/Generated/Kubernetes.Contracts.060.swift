public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling {
    public struct V1beta1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling {
    public var v1beta1: Kubernetes.Path.Scheduling.V1beta1 { .init(contract: contract) }
}

extension Kubernetes.Path.Scheduling.V1beta1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.scheduling.v1beta1.get() }
}
