public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts2.Resource.V1alpha3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var deviceTaintRules: KubernetesContracts2.Resource.V1alpha3.Watch.DeviceTaintRules { get }
            var resourcePoolStatusRequests: KubernetesContracts2.Resource.V1alpha3.Watch.ResourcePoolStatusRequests { get }
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.Watch: HTTP.Interface {}
