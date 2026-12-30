public import Kubernetes_Calls_1

extension Kubernetes.Path.Admissionregistration.V1alpha1 {
    public struct Watch: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration.V1alpha1 {
    public var watch: Kubernetes.Path.Admissionregistration.V1alpha1.Watch { .init(contract: contract) }
}
