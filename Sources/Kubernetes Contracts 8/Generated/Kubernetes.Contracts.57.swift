public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts8.Scheduling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1beta1: V1beta1.Interface, Sendable {
        public protocol Interface {
            var compositePodGroups: KubernetesContracts8.Scheduling.V1beta1.CompositePodGroups { get }
            var namespaces: KubernetesContracts8.Scheduling.V1beta1.Namespaces { get }
            var podGroups: KubernetesContracts8.Scheduling.V1beta1.PodGroups { get }
            var watch: KubernetesContracts8.Scheduling.V1beta1.Watch { get }
            var workloads: KubernetesContracts8.Scheduling.V1beta1.Workloads { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts8.Scheduling.V1beta1: HTTP.Interface {}

extension KubernetesContracts8.Scheduling.V1beta1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io/v1beta1"
        HTTP.Segment("")
    }
}
