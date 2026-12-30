public import Kubernetes_Calls_1

extension Kubernetes.Path.Certificates.V1beta1.Watch {
    public struct Namespaces: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Certificates.V1beta1.Watch {
    public var namespaces: Kubernetes.Path.Certificates.V1beta1.Watch.Namespaces { .init(contract: contract) }
}
