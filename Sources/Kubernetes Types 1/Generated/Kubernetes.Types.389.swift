import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1PodFailurePolicyRule: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var name: String?
        @Named("onExitCodes")
        public var onExitCodes: Kubernetes.BatchV1PodFailurePolicyOnExitCodesRequirement?
        @Named("onPodConditions")
        public var onPodConditions: [Kubernetes.BatchV1PodFailurePolicyOnPodConditionsPattern]?

        public init(
            action: String,
            name: String? = nil,
            onExitCodes: Kubernetes.BatchV1PodFailurePolicyOnExitCodesRequirement? = nil,
            onPodConditions: [Kubernetes.BatchV1PodFailurePolicyOnPodConditionsPattern]? = nil
        ) {
            self.action = action
            self.name = name
            self.onExitCodes = onExitCodes
            self.onPodConditions = onPodConditions
        }
    }
}
