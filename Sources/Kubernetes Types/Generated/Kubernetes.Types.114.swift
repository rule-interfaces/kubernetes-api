import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HorizontalPodAutoscaler: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus?

        public init(
            spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
