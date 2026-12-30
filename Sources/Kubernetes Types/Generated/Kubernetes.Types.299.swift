import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2MetricSpec: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("containerResource")
        public var containerResource: Kubernetes.AutoscalingV2ContainerResourceMetricSource?
        public var external: Kubernetes.AutoscalingV2ExternalMetricSource?
        public var object: Kubernetes.AutoscalingV2ObjectMetricSource?
        public var pods: Kubernetes.AutoscalingV2PodsMetricSource?
        public var resource: Kubernetes.AutoscalingV2ResourceMetricSource?

        public init(
            type: String,
            containerResource: Kubernetes.AutoscalingV2ContainerResourceMetricSource? = nil,
            external: Kubernetes.AutoscalingV2ExternalMetricSource? = nil,
            object: Kubernetes.AutoscalingV2ObjectMetricSource? = nil,
            pods: Kubernetes.AutoscalingV2PodsMetricSource? = nil,
            resource: Kubernetes.AutoscalingV2ResourceMetricSource? = nil
        ) {
            self.type = type
            self.containerResource = containerResource
            self.external = external
            self.object = object
            self.pods = pods
            self.resource = resource
        }
    }
}
