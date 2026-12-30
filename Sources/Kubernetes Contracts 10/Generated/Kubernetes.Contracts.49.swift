public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
import Kubernetes_Contracts_1
import Kubernetes_Contracts_2
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts10 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Core: Core.Interface, Sendable {
        public protocol Interface {
            var v1: KubernetesContracts10.Core.V1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIVersions
        }
    }
}

extension KubernetesContracts10.Core: HTTP.Interface {}

extension KubernetesContracts10.Core.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api"
        HTTP.Segment("")
    }
}
