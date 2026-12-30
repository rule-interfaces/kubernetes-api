public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.InternalApiserver.V1alpha1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var storageVersions: KubernetesContracts6.InternalApiserver.V1alpha1.Watch.StorageVersions { get }
        }
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.Watch: HTTP.Interface {}
