public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum NetworkingV1IngressClassDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case networkingV1IngressClass(Kubernetes.NetworkingV1IngressClass)
        case other(JSON)
    }
}

extension Kubernetes.NetworkingV1IngressClassDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("IngressClass") { return .networkingV1IngressClass(try Kubernetes.NetworkingV1IngressClass.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .networkingV1IngressClass(let value): try Kubernetes.NetworkingV1IngressClass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
