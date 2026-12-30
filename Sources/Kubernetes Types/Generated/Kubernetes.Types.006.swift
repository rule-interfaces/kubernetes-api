public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoreV1ConfigMapDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coreV1ConfigMap(Kubernetes.CoreV1ConfigMap)
        case other(JSON)
    }
}

extension Kubernetes.CoreV1ConfigMapDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("ConfigMap") { return .coreV1ConfigMap(try Kubernetes.CoreV1ConfigMap.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coreV1ConfigMap(let value): try Kubernetes.CoreV1ConfigMap.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
