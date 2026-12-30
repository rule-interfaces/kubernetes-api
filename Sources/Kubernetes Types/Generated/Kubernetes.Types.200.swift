public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum RbacV1RoleBindingDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case rbacV1RoleBinding(Kubernetes.RbacV1RoleBinding)
        case other(JSON)
    }
}

extension Kubernetes.RbacV1RoleBindingDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("RoleBinding") { return .rbacV1RoleBinding(try Kubernetes.RbacV1RoleBinding.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .rbacV1RoleBinding(let value): try Kubernetes.RbacV1RoleBinding.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
