public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1FlowSchemaStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.FlowcontrolV1FlowSchemaCondition]?

        public init(conditions: [Kubernetes.FlowcontrolV1FlowSchemaCondition]? = nil) {
            self.conditions = conditions
        }
    }
}
