public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum CoordinationV1alpha2LeaseCandidateDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case coordinationV1alpha2LeaseCandidate(Kubernetes.CoordinationV1alpha2LeaseCandidate)
        case other(JSON)
    }
}

extension Kubernetes.CoordinationV1alpha2LeaseCandidateDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("LeaseCandidate") { return .coordinationV1alpha2LeaseCandidate(try Kubernetes.CoordinationV1alpha2LeaseCandidate.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .coordinationV1alpha2LeaseCandidate(let value): try Kubernetes.CoordinationV1alpha2LeaseCandidate.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
