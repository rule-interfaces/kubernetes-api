public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
import Kubernetes_Contracts_1
import Kubernetes_Contracts_2
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts10.Core {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var componentStatuses: KubernetesContracts10.Core.V1.ComponentStatuses { get }
            var configMaps: KubernetesContracts10.Core.V1.ConfigMaps { get }
            var endpoints: KubernetesContracts10.Core.V1.Endpoints { get }
            var events: KubernetesContracts10.Core.V1.Events { get }
            var limitRanges: KubernetesContracts10.Core.V1.LimitRanges { get }
            var namespaces: KubernetesContracts10.Core.V1.Namespaces { get }
            var nodes: KubernetesContracts10.Core.V1.Nodes { get }
            var persistentVolumeClaims: KubernetesContracts10.Core.V1.PersistentVolumeClaims { get }
            var persistentVolumes: KubernetesContracts10.Core.V1.PersistentVolumes { get }
            var pods: KubernetesContracts10.Core.V1.Pods { get }
            var podTemplates: KubernetesContracts10.Core.V1.PodTemplates { get }
            var replicationControllers: KubernetesContracts10.Core.V1.ReplicationControllers { get }
            var resourceQuotas: KubernetesContracts10.Core.V1.ResourceQuotas { get }
            var secrets: KubernetesContracts10.Core.V1.Secrets { get }
            var serviceAccounts: KubernetesContracts10.Core.V1.ServiceAccounts { get }
            var services: KubernetesContracts10.Core.V1.Services { get }
            var watch: KubernetesContracts10.Core.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts10.Core.V1: HTTP.Interface {}

extension KubernetesContracts10.Core.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1"
        HTTP.Segment("")
    }
}
