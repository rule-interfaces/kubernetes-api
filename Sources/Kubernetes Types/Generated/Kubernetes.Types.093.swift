public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AppsV1DaemonSetDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case appsV1DaemonSet(Kubernetes.AppsV1DaemonSet)
        case other(JSON)
    }
}

extension Kubernetes.AppsV1DaemonSetDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("DaemonSet") { return .appsV1DaemonSet(try Kubernetes.AppsV1DaemonSet.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .appsV1DaemonSet(let value): try Kubernetes.AppsV1DaemonSet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
