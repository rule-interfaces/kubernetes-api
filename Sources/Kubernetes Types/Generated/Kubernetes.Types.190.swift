public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum PolicyV1PodDisruptionBudgetDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case policyV1PodDisruptionBudget(Kubernetes.PolicyV1PodDisruptionBudget)
        case other(JSON)
    }
}

extension Kubernetes.PolicyV1PodDisruptionBudgetDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("PodDisruptionBudget") { return .policyV1PodDisruptionBudget(try Kubernetes.PolicyV1PodDisruptionBudget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .policyV1PodDisruptionBudget(let value): try Kubernetes.PolicyV1PodDisruptionBudget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
