import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1HorizontalPodAutoscalerList: Hashable, Sendable, JSON.Coded {
        public var items: [Kubernetes.AutoscalingV1HorizontalPodAutoscaler]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ListMeta?

        public init(items: [Kubernetes.AutoscalingV1HorizontalPodAutoscaler], apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ListMeta? = nil) {
            self.items = items
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}
