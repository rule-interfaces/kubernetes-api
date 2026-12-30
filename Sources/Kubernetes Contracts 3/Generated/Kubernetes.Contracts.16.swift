public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts3.Admissionregistration.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var mutatingAdmissionPolicies: KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicies { get }
            var mutatingAdmissionPolicyBindings: KubernetesContracts3.Admissionregistration.V1.Watch.MutatingAdmissionPolicyBindings { get }
            var mutatingWebhookConfigurations: KubernetesContracts3.Admissionregistration.V1.Watch.MutatingWebhookConfigurations { get }
            var validatingAdmissionPolicies: KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicies { get }
            var validatingAdmissionPolicyBindings: KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingAdmissionPolicyBindings { get }
            var validatingWebhookConfigurations: KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations { get }
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.Watch: HTTP.Interface {}
