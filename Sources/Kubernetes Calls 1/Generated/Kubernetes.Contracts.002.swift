public import Kubernetes_Types

extension Kubernetes {
    public struct Path: Sendable {
        package let contract: KubernetesContracts.API

        public init(_ api: KubernetesContracts.API) { contract = api }
    }
}

extension Kubernetes.Path {
    public struct WellKnown: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path {
    public var wellKnown: Kubernetes.Path.WellKnown { .init(contract: contract) }
}
