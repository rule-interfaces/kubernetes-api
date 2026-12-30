import Kubernetes_Contracts_3
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration {
    public var v1: Kubernetes.Path.Admissionregistration.V1 { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.admissionregistration.v1.get() }
}
