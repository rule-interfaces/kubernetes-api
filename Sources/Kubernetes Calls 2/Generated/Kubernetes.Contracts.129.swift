public import Kubernetes_Calls_1
import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Autoscaling {
    public struct V2: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Autoscaling {
    public var v2: Kubernetes.Path.Autoscaling.V2 { .init(contract: contract) }
}

extension Kubernetes.Path.Autoscaling.V2 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.autoscaling.v2.get() }
}
