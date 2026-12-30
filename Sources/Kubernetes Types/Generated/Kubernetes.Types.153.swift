public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1PriorityLevelConfigurationSpec: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var exempt: Kubernetes.FlowcontrolV1ExemptPriorityLevelConfiguration?
        public var limited: Kubernetes.FlowcontrolV1LimitedPriorityLevelConfiguration?

        public init(type: String, exempt: Kubernetes.FlowcontrolV1ExemptPriorityLevelConfiguration? = nil, limited: Kubernetes.FlowcontrolV1LimitedPriorityLevelConfiguration? = nil) {
            self.type = type
            self.exempt = exempt
            self.limited = limited
        }
    }
}
