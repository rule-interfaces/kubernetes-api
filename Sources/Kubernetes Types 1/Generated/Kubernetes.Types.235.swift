import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HorizontalPodAutoscalerBehavior: Hashable, Sendable, JSON.Coded {
        @Named("scaleDown")
        public var scaleDown: Kubernetes.AutoscalingV2HPAScalingRules?
        @Named("scaleUp")
        public var scaleUp: Kubernetes.AutoscalingV2HPAScalingRules?

        public init(scaleDown: Kubernetes.AutoscalingV2HPAScalingRules? = nil, scaleUp: Kubernetes.AutoscalingV2HPAScalingRules? = nil) {
            self.scaleDown = scaleDown
            self.scaleUp = scaleUp
        }
    }
}
