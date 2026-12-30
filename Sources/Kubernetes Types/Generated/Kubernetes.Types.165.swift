public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum LifecycleV1alpha1EvictionDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case lifecycleV1alpha1Eviction(Kubernetes.LifecycleV1alpha1Eviction)
        case other(JSON)
    }
}

extension Kubernetes.LifecycleV1alpha1EvictionDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("Eviction") { return .lifecycleV1alpha1Eviction(try Kubernetes.LifecycleV1alpha1Eviction.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .lifecycleV1alpha1Eviction(let value): try Kubernetes.LifecycleV1alpha1Eviction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
