public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Coordination {
    public struct V1alpha2: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Coordination {
    public var v1alpha2: Kubernetes.Path.Coordination.V1alpha2 { .init(contract: contract) }
}

extension Kubernetes.Path.Coordination.V1alpha2 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.coordination.v1alpha2.get() }
}
