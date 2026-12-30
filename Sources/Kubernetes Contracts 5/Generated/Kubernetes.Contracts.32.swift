public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Batch.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var cronJobs: KubernetesContracts5.Batch.V1.Watch.CronJobs { get }
            var jobs: KubernetesContracts5.Batch.V1.Watch.Jobs { get }
            var namespaces: KubernetesContracts5.Batch.V1.Watch.Namespaces { get }
        }
    }
}

extension KubernetesContracts5.Batch.V1.Watch: HTTP.Interface {}
