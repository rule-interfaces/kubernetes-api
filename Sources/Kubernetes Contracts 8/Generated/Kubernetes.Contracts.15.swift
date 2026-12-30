public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts8.RbacAuthorization.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Watch: Watch.Interface, Sendable {
        public protocol Interface {
            var clusterRoleBindings: KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoleBindings { get }
            var clusterRoles: KubernetesContracts8.RbacAuthorization.V1.Watch.ClusterRoles { get }
            var namespaces: KubernetesContracts8.RbacAuthorization.V1.Watch.Namespaces { get }
            var roleBindings: KubernetesContracts8.RbacAuthorization.V1.Watch.RoleBindings { get }
            var roles: KubernetesContracts8.RbacAuthorization.V1.Watch.Roles { get }
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Watch: HTTP.Interface {}
