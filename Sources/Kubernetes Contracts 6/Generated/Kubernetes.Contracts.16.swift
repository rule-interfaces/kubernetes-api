public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts6.Coordination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1alpha2: V1alpha2.Interface, Sendable {
        public protocol Interface {
            var leaseCandidates: KubernetesContracts6.Coordination.V1alpha2.LeaseCandidates { get }
            var namespaces: KubernetesContracts6.Coordination.V1alpha2.Namespaces { get }
            var watch: KubernetesContracts6.Coordination.V1alpha2.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts6.Coordination.V1alpha2: HTTP.Interface {}

extension KubernetesContracts6.Coordination.V1alpha2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/coordination.k8s.io/v1alpha2"
        HTTP.Segment("")
    }
}
