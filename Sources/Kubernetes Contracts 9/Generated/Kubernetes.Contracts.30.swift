public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts9.Storagemigration.V1beta1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var storageVersionMigrations: KubernetesContracts9.Storagemigration.V1beta1.Watch.StorageVersionMigrations { get }
        }
    }
}

extension KubernetesContracts9.Storagemigration.V1beta1.Watch: HTTP.Interface {}
