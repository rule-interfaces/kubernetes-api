import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1 {
    public struct ComponentStatus: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1 {
    public func componentStatus(_ name: String) -> Kubernetes.Path.Core.V1.ComponentStatus { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Core.V1.ComponentStatus {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ComponentStatus {
        try await self.contract.core.v1.componentStatuses.get(name: self.name, KubernetesContracts10.Core.V1.ComponentStatuses.Request.GetQuery(pretty: pretty))
    }
}
