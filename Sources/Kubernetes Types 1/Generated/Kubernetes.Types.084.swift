public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1PriorityLevelConfigurationStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.FlowcontrolV1PriorityLevelConfigurationCondition]?

        public init(conditions: [Kubernetes.FlowcontrolV1PriorityLevelConfigurationCondition]? = nil) {
            self.conditions = conditions
        }
    }
}
