public import Byte
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9

extension Kubernetes.Path {
    public struct LogsStep: Sendable {
        package let contract: KubernetesContracts.API
        package let logpath: String
    }
}

extension Kubernetes.Path {
    public func logs(_ logpath: String) -> Kubernetes.Path.LogsStep { .init(contract: contract, logpath: logpath) }
}

extension Kubernetes.Path.LogsStep {
    public func get() async throws(Kubernetes.Failure) -> [Byte] { try await self.contract.logs.get(logpath: self.logpath) }
}
