public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts8.Scheduling.V1beta1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var compositePodGroups: KubernetesContracts8.Scheduling.V1beta1.Watch.CompositePodGroups { get }
            var namespaces: KubernetesContracts8.Scheduling.V1beta1.Watch.Namespaces { get }
            var podGroups: KubernetesContracts8.Scheduling.V1beta1.Watch.PodGroups { get }
            var workloads: KubernetesContracts8.Scheduling.V1beta1.Watch.Workloads { get }
        }
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Watch: HTTP.Interface {}
