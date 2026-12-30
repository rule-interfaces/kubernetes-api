public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum RbacV1ClusterRoleBindingDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case rbacV1ClusterRoleBinding(Kubernetes.RbacV1ClusterRoleBinding)
        case other(JSON)
    }
}

extension Kubernetes.RbacV1ClusterRoleBindingDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("ClusterRoleBinding") { return .rbacV1ClusterRoleBinding(try Kubernetes.RbacV1ClusterRoleBinding.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .rbacV1ClusterRoleBinding(let value): try Kubernetes.RbacV1ClusterRoleBinding.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
