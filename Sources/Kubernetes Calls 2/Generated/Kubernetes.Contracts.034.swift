public import Kubernetes_Calls_1
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration {
    public struct V1beta1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration {
    public var v1beta1: Kubernetes.Path.Admissionregistration.V1beta1 { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1beta1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.admissionregistration.v1beta1.get() }
}
