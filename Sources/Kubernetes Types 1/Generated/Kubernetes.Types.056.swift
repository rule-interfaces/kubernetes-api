import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1HorizontalPodAutoscaler: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AutoscalingV1HorizontalPodAutoscalerSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AutoscalingV1HorizontalPodAutoscalerStatus?

        public init(
            spec: Kubernetes.AutoscalingV1HorizontalPodAutoscalerSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AutoscalingV1HorizontalPodAutoscalerStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
