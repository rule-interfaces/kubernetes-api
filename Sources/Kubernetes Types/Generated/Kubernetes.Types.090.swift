public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AppsV1ControllerRevisionDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case appsV1ControllerRevision(Kubernetes.AppsV1ControllerRevision)
        case other(JSON)
    }
}

extension Kubernetes.AppsV1ControllerRevisionDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("ControllerRevision") { return .appsV1ControllerRevision(try Kubernetes.AppsV1ControllerRevision.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .appsV1ControllerRevision(let value): try Kubernetes.AppsV1ControllerRevision.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
