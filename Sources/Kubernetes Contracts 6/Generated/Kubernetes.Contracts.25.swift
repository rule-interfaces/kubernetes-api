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
    public struct Coordination: Coordination.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts6.Coordination.V1 { get }
            var v1alpha2: KubernetesContracts6.Coordination.V1alpha2 { get }
            var v1beta1: KubernetesContracts6.Coordination.V1beta1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts6.Coordination: HTTP.Interface {}

extension KubernetesContracts6.Coordination.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/coordination.k8s.io"
        HTTP.Segment("")
    }
}
