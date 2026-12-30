public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts3.Admissionregistration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var mutatingAdmissionPolicies: KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicies { get }
            var mutatingAdmissionPolicyBindings: KubernetesContracts3.Admissionregistration.V1.MutatingAdmissionPolicyBindings { get }
            var mutatingWebhookConfigurations: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations { get }
            var validatingAdmissionPolicies: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies { get }
            var validatingAdmissionPolicyBindings: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings { get }
            var validatingWebhookConfigurations: KubernetesContracts3.Admissionregistration.V1.ValidatingWebhookConfigurations { get }
            var watch: KubernetesContracts3.Admissionregistration.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1: HTTP.Interface {}

extension KubernetesContracts3.Admissionregistration.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1"
        HTTP.Segment("")
    }
}
