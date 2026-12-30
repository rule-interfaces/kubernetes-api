public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Autoscaling: Autoscaling.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts5.Autoscaling.V1 { get }
            var v2: KubernetesContracts5.Autoscaling.V2 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts5.Autoscaling: HTTP.Interface {}

extension KubernetesContracts5.Autoscaling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/autoscaling"
        HTTP.Segment("")
    }
}
