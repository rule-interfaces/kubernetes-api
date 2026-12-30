public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.Events.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var events: KubernetesContracts6.Events.V1.Watch.Namespaces.Events { get }
        }
    }
}

extension KubernetesContracts6.Events.V1.Watch.Namespaces: HTTP.Interface {}
