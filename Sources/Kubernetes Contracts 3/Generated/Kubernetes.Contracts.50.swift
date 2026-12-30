public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts3.Resource {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1beta2: V1beta2.Interface, Sendable {
        public protocol Interface {
            var deviceClasses: KubernetesContracts3.Resource.V1beta2.DeviceClasses { get }
            var deviceTaintRules: KubernetesContracts3.Resource.V1beta2.DeviceTaintRules { get }
            var namespaces: KubernetesContracts3.Resource.V1beta2.Namespaces { get }
            var resourceClaims: KubernetesContracts3.Resource.V1beta2.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts3.Resource.V1beta2.ResourceClaimTemplates { get }
            var resourceSlices: KubernetesContracts3.Resource.V1beta2.ResourceSlices { get }
            var watch: KubernetesContracts3.Resource.V1beta2.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2: HTTP.Interface {}

extension KubernetesContracts3.Resource.V1beta2.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1beta2"
        HTTP.Segment("")
    }
}
