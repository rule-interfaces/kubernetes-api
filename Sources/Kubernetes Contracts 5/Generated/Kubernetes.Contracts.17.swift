public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Autoscaling.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var horizontalPodAutoscalers: KubernetesContracts5.Autoscaling.V2.Watch.HorizontalPodAutoscalers { get }
            var namespaces: KubernetesContracts5.Autoscaling.V2.Watch.Namespaces { get }
        }
    }
}

extension KubernetesContracts5.Autoscaling.V2.Watch: HTTP.Interface {}
