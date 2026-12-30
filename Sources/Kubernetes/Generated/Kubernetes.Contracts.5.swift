public import JSON
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9

extension Kubernetes.Path.Openid.V1 {
    public struct Jwks: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Openid.V1 {
    public var jwks: Kubernetes.Path.Openid.V1.Jwks { .init(contract: contract) }
}

extension Kubernetes.Path.Openid.V1.Jwks {
    public func get() async throws(Kubernetes.Failure) -> JSON { try await self.contract.openid.v1.jwks.get() }
}
