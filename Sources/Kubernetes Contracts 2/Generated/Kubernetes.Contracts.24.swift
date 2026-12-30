public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts2.Resource.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var deviceClasses: KubernetesContracts2.Resource.V1.Watch.DeviceClasses { get }
            var deviceTaintRules: KubernetesContracts2.Resource.V1.Watch.DeviceTaintRules { get }
            var namespaces: KubernetesContracts2.Resource.V1.Watch.Namespaces { get }
            var resourceClaims: KubernetesContracts2.Resource.V1.Watch.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts2.Resource.V1.Watch.ResourceClaimTemplates { get }
            var resourceSlices: KubernetesContracts2.Resource.V1.Watch.ResourceSlices { get }
        }
    }
}

extension KubernetesContracts2.Resource.V1.Watch: HTTP.Interface {}
