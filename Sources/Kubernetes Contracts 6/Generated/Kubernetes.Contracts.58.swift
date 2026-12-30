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
    public struct InternalApiserver: InternalApiserver.Interface, Sendable {
        public protocol Interface {
            var v1alpha1: KubernetesContracts6.InternalApiserver.V1alpha1 { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIGroup
        }
    }
}

extension KubernetesContracts6.InternalApiserver: HTTP.Interface {}

extension KubernetesContracts6.InternalApiserver.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/internal.apiserver.k8s.io"
        HTTP.Segment("")
    }
}
