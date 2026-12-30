public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts4.Apiextensions.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var customResourceDefinitions: KubernetesContracts4.Apiextensions.V1.Watch.CustomResourceDefinitions { get }
        }
    }
}

extension KubernetesContracts4.Apiextensions.V1.Watch: HTTP.Interface {}
