public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts3.Admissionregistration.V1alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var mutatingAdmissionPolicies: KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicies { get }
            var mutatingAdmissionPolicyBindings: KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings { get }
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1alpha1.Watch: HTTP.Interface {}
