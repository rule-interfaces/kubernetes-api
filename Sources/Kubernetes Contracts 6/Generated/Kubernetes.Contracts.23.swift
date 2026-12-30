public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.Coordination.V1beta1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var leaseCandidates: KubernetesContracts6.Coordination.V1beta1.Watch.LeaseCandidates { get }
            var namespaces: KubernetesContracts6.Coordination.V1beta1.Watch.Namespaces { get }
        }
    }
}

extension KubernetesContracts6.Coordination.V1beta1.Watch: HTTP.Interface {}
