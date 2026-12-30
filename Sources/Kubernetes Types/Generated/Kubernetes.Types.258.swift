public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum SchedulingV1beta1CompositePodGroupDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case schedulingV1beta1CompositePodGroup(Kubernetes.SchedulingV1beta1CompositePodGroup)
        case other(JSON)
    }
}

extension Kubernetes.SchedulingV1beta1CompositePodGroupDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("CompositePodGroup") {
                    return .schedulingV1beta1CompositePodGroup(try Kubernetes.SchedulingV1beta1CompositePodGroup.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .schedulingV1beta1CompositePodGroup(let value): try Kubernetes.SchedulingV1beta1CompositePodGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
