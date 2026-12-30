import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2MetricStatus: Hashable, Sendable, JSON.Coded {
        @Named("containerResource")
        public var containerResource: Kubernetes.AutoscalingV2ContainerResourceMetricStatus?
        public var external: Kubernetes.AutoscalingV2ExternalMetricStatus?
        public var object: Kubernetes.AutoscalingV2ObjectMetricStatus?
        public var pods: Kubernetes.AutoscalingV2PodsMetricStatus?
        public var resource: Kubernetes.AutoscalingV2ResourceMetricStatus?
        public var type: String?

        public init(
            containerResource: Kubernetes.AutoscalingV2ContainerResourceMetricStatus? = nil,
            external: Kubernetes.AutoscalingV2ExternalMetricStatus? = nil,
            object: Kubernetes.AutoscalingV2ObjectMetricStatus? = nil,
            pods: Kubernetes.AutoscalingV2PodsMetricStatus? = nil,
            resource: Kubernetes.AutoscalingV2ResourceMetricStatus? = nil,
            type: String? = nil
        ) {
            self.containerResource = containerResource
            self.external = external
            self.object = object
            self.pods = pods
            self.resource = resource
            self.type = type
        }
    }
}
