public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.Discovery.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var endpointSlices: KubernetesContracts6.Discovery.V1.Watch.EndpointSlices { get }
            var namespaces: KubernetesContracts6.Discovery.V1.Watch.Namespaces { get }
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Watch: HTTP.Interface {}
