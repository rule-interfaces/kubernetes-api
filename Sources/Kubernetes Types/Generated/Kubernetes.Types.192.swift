import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RbacV1ClusterRoleBinding: Hashable, Sendable, JSON.Coded {
        @Named("roleRef")
        public var roleRef: Kubernetes.RbacV1RoleRef
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var subjects: [Kubernetes.RbacV1Subject]?

        public init(roleRef: Kubernetes.RbacV1RoleRef, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, subjects: [Kubernetes.RbacV1Subject]? = nil) {
            self.roleRef = roleRef
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.subjects = subjects
        }
    }
}
