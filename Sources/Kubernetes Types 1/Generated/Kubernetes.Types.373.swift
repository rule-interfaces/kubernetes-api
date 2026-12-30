public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1WorkloadPodGroupDisruptionMode: Hashable, Sendable, JSON.Coded {
        public var all: JSON?
        public var single: JSON?

        public init(all: JSON? = nil, single: JSON? = nil) {
            self.all = all
            self.single = single
        }
    }
}
