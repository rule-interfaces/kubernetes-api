public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts7.Policy {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var namespaces: KubernetesContracts7.Policy.V1.Namespaces { get }
            var podDisruptionBudgets: KubernetesContracts7.Policy.V1.PodDisruptionBudgets { get }
            var watch: KubernetesContracts7.Policy.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts7.Policy.V1: HTTP.Interface {}

extension KubernetesContracts7.Policy.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/policy/v1"
        HTTP.Segment("")
    }
}
