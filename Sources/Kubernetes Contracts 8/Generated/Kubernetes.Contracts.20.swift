public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts8.Scheduling.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var priorityClasses: KubernetesContracts8.Scheduling.V1.Watch.PriorityClasses { get }
        }
    }
}

extension KubernetesContracts8.Scheduling.V1.Watch: HTTP.Interface {}
