public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts6.FlowcontrolApiserver {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var flowSchemas: KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas { get }
            var priorityLevelConfigurations: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations { get }
            var watch: KubernetesContracts6.FlowcontrolApiserver.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1: HTTP.Interface {}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1"
        HTTP.Segment("")
    }
}
