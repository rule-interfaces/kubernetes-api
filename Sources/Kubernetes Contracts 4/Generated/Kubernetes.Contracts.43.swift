public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts4.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var controllerRevisions: KubernetesContracts4.Apps.V1.ControllerRevisions { get }
            var daemonSets: KubernetesContracts4.Apps.V1.DaemonSets { get }
            var deployments: KubernetesContracts4.Apps.V1.Deployments { get }
            var namespaces: KubernetesContracts4.Apps.V1.Namespaces { get }
            var replicaSets: KubernetesContracts4.Apps.V1.ReplicaSets { get }
            var statefulSets: KubernetesContracts4.Apps.V1.StatefulSets { get }
            var watch: KubernetesContracts4.Apps.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts4.Apps.V1: HTTP.Interface {}

extension KubernetesContracts4.Apps.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apps/v1"
        HTTP.Segment("")
    }
}
