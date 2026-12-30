import Kubernetes_Contracts_3
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path {
    public struct Admissionregistration: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var admissionregistration: Kubernetes.Path.Admissionregistration { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup { try await self.contract.admissionregistration.get() }
}
