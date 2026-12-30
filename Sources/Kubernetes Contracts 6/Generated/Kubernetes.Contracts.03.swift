public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.Coordination.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var leases: KubernetesContracts6.Coordination.V1.Namespaces.Leases { get }
        }
    }
}

extension KubernetesContracts6.Coordination.V1.Namespaces: HTTP.Interface {}
