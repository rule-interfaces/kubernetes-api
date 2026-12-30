public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3CompositePodGroupStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil) {
            self.conditions = conditions
        }
    }
}
