public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.FlowcontrolApiserver {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.FlowcontrolApiserver {
    public var v1: Kubernetes.Path.FlowcontrolApiserver.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.FlowcontrolApiserver.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.flowcontrolApiserver.v1.get() }
}
