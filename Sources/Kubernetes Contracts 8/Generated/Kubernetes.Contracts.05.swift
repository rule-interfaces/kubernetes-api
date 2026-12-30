public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KubernetesContracts8.RbacAuthorization.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var roleBindings: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings { get }
            var roles: KubernetesContracts8.RbacAuthorization.V1.Namespaces.Roles { get }
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces: HTTP.Interface {}
