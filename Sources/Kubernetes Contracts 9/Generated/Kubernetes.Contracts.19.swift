public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts9.Storage.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var csiDrivers: KubernetesContracts9.Storage.V1.Watch.CsiDrivers { get }
            var csiNodes: KubernetesContracts9.Storage.V1.Watch.CsiNodes { get }
            var csiStorageCapacities: KubernetesContracts9.Storage.V1.Watch.CsiStorageCapacities { get }
            var namespaces: KubernetesContracts9.Storage.V1.Watch.Namespaces { get }
            var storageClasses: KubernetesContracts9.Storage.V1.Watch.StorageClasses { get }
            var volumeAttachments: KubernetesContracts9.Storage.V1.Watch.VolumeAttachments { get }
            var volumeAttributesClasses: KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses { get }
        }
    }
}

extension KubernetesContracts9.Storage.V1.Watch: HTTP.Interface {}
