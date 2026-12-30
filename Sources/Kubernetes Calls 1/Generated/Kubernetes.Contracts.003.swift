public import JSON
import Kubernetes_Contracts_3
public import Kubernetes_Types

extension Kubernetes.Path.WellKnown {
    public struct OpenidConfiguration: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.WellKnown {
    public var openidConfiguration: Kubernetes.Path.WellKnown.OpenidConfiguration { .init(contract: contract) }
}

extension Kubernetes.Path.WellKnown.OpenidConfiguration {
    public func get() async throws(Kubernetes.Failure) -> JSON { try await self.contract.wellKnown.openidConfiguration.get() }
}
