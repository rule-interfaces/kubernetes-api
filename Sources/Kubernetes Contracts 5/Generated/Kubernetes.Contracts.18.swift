public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts5.Autoscaling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var horizontalPodAutoscalers: KubernetesContracts5.Autoscaling.V2.HorizontalPodAutoscalers { get }
            var namespaces: KubernetesContracts5.Autoscaling.V2.Namespaces { get }
            var watch: KubernetesContracts5.Autoscaling.V2.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts5.Autoscaling.V2: HTTP.Interface {}

extension KubernetesContracts5.Autoscaling.V2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/autoscaling/v2"
        HTTP.Segment("")
    }
}
