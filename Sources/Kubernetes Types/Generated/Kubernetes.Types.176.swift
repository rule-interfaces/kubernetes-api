public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum NetworkingV1IngressDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case networkingV1Ingress(Kubernetes.NetworkingV1Ingress)
        case other(JSON)
    }
}

extension Kubernetes.NetworkingV1IngressDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Ingress") { return .networkingV1Ingress(try Kubernetes.NetworkingV1Ingress.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .networkingV1Ingress(let value): try Kubernetes.NetworkingV1Ingress.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
