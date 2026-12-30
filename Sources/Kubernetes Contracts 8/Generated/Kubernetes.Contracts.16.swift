public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts8.RbacAuthorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var clusterRoleBindings: KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings { get }
            var clusterRoles: KubernetesContracts8.RbacAuthorization.V1.ClusterRoles { get }
            var namespaces: KubernetesContracts8.RbacAuthorization.V1.Namespaces { get }
            var roleBindings: KubernetesContracts8.RbacAuthorization.V1.RoleBindings { get }
            var roles: KubernetesContracts8.RbacAuthorization.V1.Roles { get }
            var watch: KubernetesContracts8.RbacAuthorization.V1.Watch { get }
            func get() async throws(Kubernetes.Failure) -> Kubernetes.MetaV1APIResourceList
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1: HTTP.Interface {}

extension KubernetesContracts8.RbacAuthorization.V1.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/rbac.authorization.k8s.io/v1"
        HTTP.Segment("")
    }
}
