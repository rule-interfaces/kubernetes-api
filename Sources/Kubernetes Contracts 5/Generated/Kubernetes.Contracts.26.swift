public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Batch.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var cronJobs: KubernetesContracts5.Batch.V1.Namespaces.CronJobs { get }
            var jobs: KubernetesContracts5.Batch.V1.Namespaces.Jobs { get }
        }
    }
}

extension KubernetesContracts5.Batch.V1.Namespaces: HTTP.Interface {}
