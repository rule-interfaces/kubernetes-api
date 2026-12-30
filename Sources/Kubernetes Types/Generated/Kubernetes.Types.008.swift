public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoreV1EndpointsDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coreV1Endpoints(Kubernetes.CoreV1Endpoints)
        case other(JSON)
    }
}

extension Kubernetes.CoreV1EndpointsDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Endpoints") { return .coreV1Endpoints(try Kubernetes.CoreV1Endpoints.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coreV1Endpoints(let value): try Kubernetes.CoreV1Endpoints.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
