public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts8.Scheduling.V1alpha3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var compositePodGroups: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups { get }
            var podGroups: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.PodGroups { get }
            var workloads: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads { get }
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces: HTTP.Interface {}
