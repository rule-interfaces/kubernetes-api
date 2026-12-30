public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum ResourceV1DeviceTaintRuleDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case resourceV1DeviceTaintRule(Kubernetes.ResourceV1DeviceTaintRule)
        case other(JSON)
    }
}

extension Kubernetes.ResourceV1DeviceTaintRuleDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("DeviceTaintRule") { return .resourceV1DeviceTaintRule(try Kubernetes.ResourceV1DeviceTaintRule.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .resourceV1DeviceTaintRule(let value): try Kubernetes.ResourceV1DeviceTaintRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
