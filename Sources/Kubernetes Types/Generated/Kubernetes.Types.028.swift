public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoreV1SecretDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coreV1Secret(Kubernetes.CoreV1Secret)
        case other(JSON)
    }
}

extension Kubernetes.CoreV1SecretDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Secret") { return .coreV1Secret(try Kubernetes.CoreV1Secret.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coreV1Secret(let value): try Kubernetes.CoreV1Secret.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
