public import Kubernetes_Calls_1
import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Certificates {
    public struct V1beta1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Certificates {
    public var v1beta1: Kubernetes.Path.Certificates.V1beta1 { .init(contract: contract) }
}

extension Kubernetes.Path.Certificates.V1beta1 {
    public func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList { try await self.contract.certificates.v1beta1.get() }
}
