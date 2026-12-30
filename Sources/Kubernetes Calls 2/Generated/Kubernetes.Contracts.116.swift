public import Kubernetes_Calls_1
import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Autoscaling {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Autoscaling {
    public var v1: Kubernetes.Path.Autoscaling.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Autoscaling.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.autoscaling.v1.get() }
}
