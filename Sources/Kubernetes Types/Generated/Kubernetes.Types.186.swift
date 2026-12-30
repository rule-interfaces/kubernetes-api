public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum NodeV1RuntimeClassDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case nodeV1RuntimeClass(Kubernetes.NodeV1RuntimeClass)
        case other(JSON)
    }
}

extension Kubernetes.NodeV1RuntimeClassDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("RuntimeClass") { return .nodeV1RuntimeClass(try Kubernetes.NodeV1RuntimeClass.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .nodeV1RuntimeClass(let value): try Kubernetes.NodeV1RuntimeClass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
