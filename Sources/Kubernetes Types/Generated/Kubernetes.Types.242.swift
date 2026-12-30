public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum SchedulingV1PriorityClassDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case schedulingV1PriorityClass(Kubernetes.SchedulingV1PriorityClass)
        case other(JSON)
    }
}

extension Kubernetes.SchedulingV1PriorityClassDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("PriorityClass") { return .schedulingV1PriorityClass(try Kubernetes.SchedulingV1PriorityClass.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .schedulingV1PriorityClass(let value): try Kubernetes.SchedulingV1PriorityClass.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
