public import Kubernetes_Calls_1

extension Kubernetes.Path {
    public struct Openid: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var openid: Kubernetes.Path.Openid { .init(contract: contract) }
}
