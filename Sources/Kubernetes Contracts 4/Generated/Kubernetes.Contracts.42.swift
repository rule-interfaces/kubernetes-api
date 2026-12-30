public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts4.Apps.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var controllerRevisions: KubernetesContracts4.Apps.V1.Watch.ControllerRevisions { get }
            var daemonSets: KubernetesContracts4.Apps.V1.Watch.DaemonSets { get }
            var deployments: KubernetesContracts4.Apps.V1.Watch.Deployments { get }
            var namespaces: KubernetesContracts4.Apps.V1.Watch.Namespaces { get }
            var replicaSets: KubernetesContracts4.Apps.V1.Watch.ReplicaSets { get }
            var statefulSets: KubernetesContracts4.Apps.V1.Watch.StatefulSets { get }
        }
    }
}

extension KubernetesContracts4.Apps.V1.Watch: HTTP.Interface {}
