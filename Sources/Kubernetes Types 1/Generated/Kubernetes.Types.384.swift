import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HPAScalingRules: Hashable, Sendable, JSON.Coded {
        public var policies: [Kubernetes.AutoscalingV2HPAScalingPolicy]?
        @Named("selectPolicy")
        public var selectPolicy: String?
        @Named("stabilizationWindowSeconds")
        public var stabilizationWindowSeconds: Int32?
        public var tolerance: String?

        public init(policies: [Kubernetes.AutoscalingV2HPAScalingPolicy]? = nil, selectPolicy: String? = nil, stabilizationWindowSeconds: Int32? = nil, tolerance: String? = nil) {
            self.policies = policies
            self.selectPolicy = selectPolicy
            self.stabilizationWindowSeconds = stabilizationWindowSeconds
            self.tolerance = tolerance
        }
    }
}
