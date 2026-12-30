public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum EventsV1EventDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case eventsV1Event(Kubernetes.EventsV1Event)
        case other(JSON)
    }
}

extension Kubernetes.EventsV1EventDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Event") { return .eventsV1Event(try Kubernetes.EventsV1Event.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .eventsV1Event(let value): try Kubernetes.EventsV1Event.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
