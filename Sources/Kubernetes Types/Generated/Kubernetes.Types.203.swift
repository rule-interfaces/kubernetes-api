public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum RbacV1RoleDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case rbacV1Role(Kubernetes.RbacV1Role)
        case other(JSON)
    }
}

extension Kubernetes.RbacV1RoleDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Role") { return .rbacV1Role(try Kubernetes.RbacV1Role.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .rbacV1Role(let value): try Kubernetes.RbacV1Role.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
