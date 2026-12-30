public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum LifecycleV1alpha1EvictionRequestDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case lifecycleV1alpha1EvictionRequest(Kubernetes.LifecycleV1alpha1EvictionRequest)
        case other(JSON)
    }
}

extension Kubernetes.LifecycleV1alpha1EvictionRequestDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("EvictionRequest") { return .lifecycleV1alpha1EvictionRequest(try Kubernetes.LifecycleV1alpha1EvictionRequest.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .lifecycleV1alpha1EvictionRequest(let value): try Kubernetes.LifecycleV1alpha1EvictionRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
