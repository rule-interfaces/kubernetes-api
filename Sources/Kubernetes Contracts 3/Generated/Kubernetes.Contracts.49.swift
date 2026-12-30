public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts3.Resource.V1beta2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var deviceClasses: KubernetesContracts3.Resource.V1beta2.Watch.DeviceClasses { get }
            var deviceTaintRules: KubernetesContracts3.Resource.V1beta2.Watch.DeviceTaintRules { get }
            var namespaces: KubernetesContracts3.Resource.V1beta2.Watch.Namespaces { get }
            var resourceClaims: KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaims { get }
            var resourceClaimTemplates: KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaimTemplates { get }
            var resourceSlices: KubernetesContracts3.Resource.V1beta2.Watch.ResourceSlices { get }
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Watch: HTTP.Interface {}
