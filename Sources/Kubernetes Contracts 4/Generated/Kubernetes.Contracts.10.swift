public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts4.Apiregistration.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var apiServices: KubernetesContracts4.Apiregistration.V1.Watch.ApiServices { get }
        }
    }
}

extension KubernetesContracts4.Apiregistration.V1.Watch: HTTP.Interface {}
