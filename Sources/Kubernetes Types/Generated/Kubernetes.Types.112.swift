public import JSON
public import Kubernetes_Types_1

extension Kubernetes {
    public enum AutoscalingV1HorizontalPodAutoscalerDeletion: Hashable, Sendable, JSON.Coded {
        indirect case metaV1Status(Kubernetes.MetaV1Status)
        indirect case autoscalingV1HorizontalPodAutoscaler(Kubernetes.AutoscalingV1HorizontalPodAutoscaler)
        case other(JSON)
    }
}

extension Kubernetes.AutoscalingV1HorizontalPodAutoscalerDeletion {
    public static var coder: Kubernetes.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("HorizontalPodAutoscaler") {
                    return .autoscalingV1HorizontalPodAutoscaler(try Kubernetes.AutoscalingV1HorizontalPodAutoscaler.coder.parse(json: json))
                }
                if json.isObject && json["kind"] == .string("Status") { return .metaV1Status(try Kubernetes.MetaV1Status.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metaV1Status(let value): try Kubernetes.MetaV1Status.coder.json(value)
                case .autoscalingV1HorizontalPodAutoscaler(let value): try Kubernetes.AutoscalingV1HorizontalPodAutoscaler.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
