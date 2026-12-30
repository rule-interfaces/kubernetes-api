public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types

extension KubernetesContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var openidConfiguration: KubernetesContracts3.WellKnown.OpenidConfiguration { get }
        }
    }
}

extension KubernetesContracts3.WellKnown: HTTP.Interface {}

extension KubernetesContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apis: Apis.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroupList
        }
    }
}

extension KubernetesContracts3.Apis: HTTP.Interface {}

extension KubernetesContracts3.Apis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis"
        HTTP.Segment("")
    }
}
