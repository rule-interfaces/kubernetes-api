public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoreV1ReplicationControllerDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coreV1ReplicationController(Kubernetes.CoreV1ReplicationController)
        case other(JSON)
    }
}

extension Kubernetes.CoreV1ReplicationControllerDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("ReplicationController") { return .coreV1ReplicationController(try Kubernetes.CoreV1ReplicationController.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coreV1ReplicationController(let value): try Kubernetes.CoreV1ReplicationController.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
