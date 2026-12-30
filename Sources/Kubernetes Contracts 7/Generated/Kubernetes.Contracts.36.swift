public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networking: Networking.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts7.Networking.V1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts7.Networking: HTTP.Interface {}

extension KubernetesContracts7.Networking.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/networking.k8s.io"
        HTTP.Segment("")
    }
}
