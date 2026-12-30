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
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var deviceClasses: KubernetesContracts2.Resource.V1.DeviceClasses { get }
            var deviceTaintRules: KubernetesContracts2.Resource.V1.DeviceTaintRules { get }
            var namespaces: KubernetesContracts2.Resource.V1.Namespaces { get }
            var resourceClaims: KubernetesContracts2.Resource.V1.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts2.Resource.V1.ResourceClaimTemplates { get }
            var resourceSlices: KubernetesContracts2.Resource.V1.ResourceSlices { get }
            var watch: KubernetesContracts2.Resource.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts2.Resource.V1: HTTP.Interface {}

extension KubernetesContracts2.Resource.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1"
        HTTP.Segment("")
    }
}
