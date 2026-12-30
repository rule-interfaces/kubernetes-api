public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts4.Apiextensions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var customResourceDefinitions: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions { get }
            var watch: KubernetesContracts4.Apiextensions.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts4.Apiextensions.V1: HTTP.Interface {}

extension KubernetesContracts4.Apiextensions.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apiextensions.k8s.io/v1"
        HTTP.Segment("")
    }
}
