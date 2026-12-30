public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.Coordination.V1alpha2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var leaseCandidates: KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates { get }
        }
    }
}

extension KubernetesContracts6.Coordination.V1alpha2.Namespaces: HTTP.Interface {}
