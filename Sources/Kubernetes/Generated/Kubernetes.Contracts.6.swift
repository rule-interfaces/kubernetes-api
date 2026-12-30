public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Version: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var version: Kubernetes.Path.Version { .init(contract: contract) }
}

extension Kubernetes.Path.Version {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.VersionInfo { try await self.contract.version.get() }
}
