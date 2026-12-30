public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoreV1NodeDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coreV1Node(Kubernetes.CoreV1Node)
        case other(JSON)
    }
}

extension Kubernetes.CoreV1NodeDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Node") { return .coreV1Node(try Kubernetes.CoreV1Node.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coreV1Node(let value): try Kubernetes.CoreV1Node.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
