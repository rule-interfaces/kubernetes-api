public import Kubernetes_Calls_1

extension Kubernetes.Path.Openid {
    public struct V1: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Openid {
    public var v1: Kubernetes.Path.Openid.V1 { .init(contract: contract) }
}
