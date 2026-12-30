public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Kubernetes_Types

extension KubernetesContracts3.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenidConfiguration: OpenidConfiguration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Kubernetes.Failure) -> JSON
        }
    }
}

extension KubernetesContracts3.WellKnown.OpenidConfiguration: HTTP.Interface {}

extension KubernetesContracts3.WellKnown.OpenidConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        ".well-known/openid-configuration"
        HTTP.Segment("")
    }
}
