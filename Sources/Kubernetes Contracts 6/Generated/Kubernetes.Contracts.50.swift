public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts6.FlowcontrolApiserver.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var flowSchemas: KubernetesContracts6.FlowcontrolApiserver.V1.Watch.FlowSchemas { get }
            var priorityLevelConfigurations: KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations { get }
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch: HTTP.Interface {}
