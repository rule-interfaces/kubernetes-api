public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1WorkloadTopologyConstraint: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}
