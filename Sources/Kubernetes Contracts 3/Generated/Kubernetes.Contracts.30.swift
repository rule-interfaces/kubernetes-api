public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admissionregistration: Admissionregistration.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts3.Admissionregistration.V1 { get }
            var v1alpha1: KubernetesContracts3.Admissionregistration.V1alpha1 { get }
            var v1beta1: KubernetesContracts3.Admissionregistration.V1beta1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts3.Admissionregistration: HTTP.Interface {}

extension KubernetesContracts3.Admissionregistration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io"
        HTTP.Segment("")
    }
}
