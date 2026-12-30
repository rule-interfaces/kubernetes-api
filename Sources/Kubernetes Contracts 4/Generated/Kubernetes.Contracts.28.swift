public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts4.Apps.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var controllerRevisions: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions { get }
            var daemonSets: KubernetesContracts4.Apps.V1.Namespaces.DaemonSets { get }
            var deployments: KubernetesContracts4.Apps.V1.Namespaces.Deployments { get }
            var replicaSets: KubernetesContracts4.Apps.V1.Namespaces.ReplicaSets { get }
            var statefulSets: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets { get }
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces: HTTP.Interface {}
