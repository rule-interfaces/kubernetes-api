public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts5.Autoscaling.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var horizontalPodAutoscalers: KubernetesContracts5.Autoscaling.V1.Namespaces.HorizontalPodAutoscalers { get }
        }
    }
}

extension KubernetesContracts5.Autoscaling.V1.Namespaces: HTTP.Interface {}
