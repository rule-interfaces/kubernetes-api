public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts9.Storage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var csiDrivers: KubernetesContracts9.Storage.V1.CsiDrivers { get }
            var csiNodes: KubernetesContracts9.Storage.V1.CsiNodes { get }
            var csiStorageCapacities: KubernetesContracts9.Storage.V1.CsiStorageCapacities { get }
            var namespaces: KubernetesContracts9.Storage.V1.Namespaces { get }
            var storageClasses: KubernetesContracts9.Storage.V1.StorageClasses { get }
            var volumeAttachments: KubernetesContracts9.Storage.V1.VolumeAttachments { get }
            var volumeAttributesClasses: KubernetesContracts9.Storage.V1.VolumeAttributesClasses { get }
            var watch: KubernetesContracts9.Storage.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts9.Storage.V1: HTTP.Interface {}

extension KubernetesContracts9.Storage.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storage.k8s.io/v1"
        HTTP.Segment("")
    }
}
