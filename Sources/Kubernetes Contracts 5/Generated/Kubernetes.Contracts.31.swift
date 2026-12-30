public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Batch.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var cronJobs: KubernetesContracts5.Batch.V1.Watch.Namespaces.CronJobs { get }
            var jobs: KubernetesContracts5.Batch.V1.Watch.Namespaces.Jobs { get }
        }
    }
}

extension KubernetesContracts5.Batch.V1.Watch.Namespaces: HTTP.Interface {}
