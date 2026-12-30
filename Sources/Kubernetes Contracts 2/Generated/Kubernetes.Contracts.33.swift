public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts2.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1alpha3: V1alpha3.Interface, Sendable {
        public protocol Interface {
            var deviceTaintRules: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules { get }
            var resourcePoolStatusRequests: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests { get }
            var watch: KubernetesContracts2.Resource.V1alpha3.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3: HTTP.Interface {}

extension KubernetesContracts2.Resource.V1alpha3.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3"
        HTTP.Segment("")
    }
}
