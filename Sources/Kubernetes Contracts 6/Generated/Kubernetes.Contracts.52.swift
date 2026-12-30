public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FlowcontrolApiserver: FlowcontrolApiserver.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts6.FlowcontrolApiserver.V1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver: HTTP.Interface {}

extension KubernetesContracts6.FlowcontrolApiserver.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io"
        HTTP.Segment("")
    }
}
