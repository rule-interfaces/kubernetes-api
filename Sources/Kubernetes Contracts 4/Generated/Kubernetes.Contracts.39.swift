public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts4.Apps.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var controllerRevisions: KubernetesContracts4.Apps.V1.Watch.Namespaces.ControllerRevisions { get }
            var daemonSets: KubernetesContracts4.Apps.V1.Watch.Namespaces.DaemonSets { get }
            var deployments: KubernetesContracts4.Apps.V1.Watch.Namespaces.Deployments { get }
            var replicaSets: KubernetesContracts4.Apps.V1.Watch.Namespaces.ReplicaSets { get }
            var statefulSets: KubernetesContracts4.Apps.V1.Watch.Namespaces.StatefulSets { get }
        }
    }
}

extension KubernetesContracts4.Apps.V1.Watch.Namespaces: HTTP.Interface {}
