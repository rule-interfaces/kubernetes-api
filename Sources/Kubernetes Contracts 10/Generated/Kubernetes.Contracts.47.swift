public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts10.Core.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var configMaps: KubernetesContracts10.Core.V1.Watch.ConfigMaps { get }
            var endpoints: KubernetesContracts10.Core.V1.Watch.Endpoints { get }
            var events: KubernetesContracts10.Core.V1.Watch.Events { get }
            var limitRanges: KubernetesContracts10.Core.V1.Watch.LimitRanges { get }
            var namespaces: KubernetesContracts10.Core.V1.Watch.Namespaces { get }
            var nodes: KubernetesContracts10.Core.V1.Watch.Nodes { get }
            var persistentVolumeClaims: KubernetesContracts10.Core.V1.Watch.PersistentVolumeClaims { get }
            var persistentVolumes: KubernetesContracts10.Core.V1.Watch.PersistentVolumes { get }
            var pods: KubernetesContracts10.Core.V1.Watch.Pods { get }
            var podTemplates: KubernetesContracts10.Core.V1.Watch.PodTemplates { get }
            var replicationControllers: KubernetesContracts10.Core.V1.Watch.ReplicationControllers { get }
            var resourceQuotas: KubernetesContracts10.Core.V1.Watch.ResourceQuotas { get }
            var secrets: KubernetesContracts10.Core.V1.Watch.Secrets { get }
            var serviceAccounts: KubernetesContracts10.Core.V1.Watch.ServiceAccounts { get }
            var services: KubernetesContracts10.Core.V1.Watch.Services { get }
        }
    }
}

extension KubernetesContracts10.Core.V1.Watch: HTTP.Interface {}
