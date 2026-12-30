public import Byte
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9

extension Kubernetes.Path {
    public struct Logs: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var logs: Kubernetes.Path.Logs { .init(contract: contract) }
}

extension Kubernetes.Path.Logs {
    public func get() async throws(Kubernetes.Failure) -> [Byte] { try await self.contract.logs.get() }
}
