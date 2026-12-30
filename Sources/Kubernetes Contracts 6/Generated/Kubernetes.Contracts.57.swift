public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts6.InternalApiserver {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1alpha1: V1alpha1.Interface, Sendable {
        public protocol Interface {
            var storageVersions: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions { get }
            var watch: KubernetesContracts6.InternalApiserver.V1alpha1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1: HTTP.Interface {}

extension KubernetesContracts6.InternalApiserver.V1alpha1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/internal.apiserver.k8s.io/v1alpha1"
        HTTP.Segment("")
    }
}
