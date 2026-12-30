public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Kubernetes_Types

extension KubernetesContracts9.Openid.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Kubernetes.Failure) -> JSON
        }
    }
}

extension KubernetesContracts9.Openid.V1.Jwks: HTTP.Interface {}

extension KubernetesContracts9.Openid.V1.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "openid/v1/jwks"
        HTTP.Segment("")
    }
}
