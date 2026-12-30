public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum RbacV1ClusterRoleDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case rbacV1ClusterRole(Kubernetes.RbacV1ClusterRole)
        case other(JSON)
    }
}

extension Kubernetes.RbacV1ClusterRoleDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("ClusterRole") { return .rbacV1ClusterRole(try Kubernetes.RbacV1ClusterRole.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .rbacV1ClusterRole(let value): try Kubernetes.RbacV1ClusterRole.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
