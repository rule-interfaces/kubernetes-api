public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts9.Storage.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var csiStorageCapacities: KubernetesContracts9.Storage.V1.Watch.Namespaces.CsiStorageCapacities { get }
        }
    }
}

extension KubernetesContracts9.Storage.V1.Watch.Namespaces: HTTP.Interface {}
