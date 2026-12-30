import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyV1PodDisruptionBudgetSpec: Hashable, Sendable, JSON.Coded {
        @Named("maxUnavailable")
        public var maxUnavailable: Kubernetes.IntOrString?
        @Named("minAvailable")
        public var minAvailable: Kubernetes.IntOrString?
        public var selector: Kubernetes.MetaV1LabelSelector?
        @Named("unhealthyPodEvictionPolicy")
        public var unhealthyPodEvictionPolicy: String?

        public init(
            maxUnavailable: Kubernetes.IntOrString? = nil,
            minAvailable: Kubernetes.IntOrString? = nil,
            selector: Kubernetes.MetaV1LabelSelector? = nil,
            unhealthyPodEvictionPolicy: String? = nil
        ) {
            self.maxUnavailable = maxUnavailable
            self.minAvailable = minAvailable
            self.selector = selector
            self.unhealthyPodEvictionPolicy = unhealthyPodEvictionPolicy
        }
    }
}
