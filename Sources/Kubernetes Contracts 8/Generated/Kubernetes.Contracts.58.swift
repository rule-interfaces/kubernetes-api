public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scheduling: Scheduling.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts8.Scheduling.V1 { get }
            var v1alpha3: KubernetesContracts8.Scheduling.V1alpha3 { get }
            var v1beta1: KubernetesContracts8.Scheduling.V1beta1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts8.Scheduling: HTTP.Interface {}

extension KubernetesContracts8.Scheduling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io"
        HTTP.Segment("")
    }
}
