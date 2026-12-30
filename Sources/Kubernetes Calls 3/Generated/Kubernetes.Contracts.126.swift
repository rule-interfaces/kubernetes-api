public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct FlowcontrolApiserver: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var flowcontrolApiserver: Kubernetes.Path.FlowcontrolApiserver { .init(contract: contract) }
}

extension Kubernetes.Path.FlowcontrolApiserver {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.flowcontrolApiserver.get() }
}
