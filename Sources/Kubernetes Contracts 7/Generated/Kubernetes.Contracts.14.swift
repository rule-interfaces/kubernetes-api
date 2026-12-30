public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts7.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1alpha1: V1alpha1.Interface, Sendable {
        public protocol Interface {
            var evictionRequests: KubernetesContracts7.Lifecycle.V1alpha1.EvictionRequests { get }
            var evictions: KubernetesContracts7.Lifecycle.V1alpha1.Evictions { get }
            var namespaces: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces { get }
            var watch: KubernetesContracts7.Lifecycle.V1alpha1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1: HTTP.Interface {}

extension KubernetesContracts7.Lifecycle.V1alpha1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1"
        HTTP.Segment("")
    }
}
