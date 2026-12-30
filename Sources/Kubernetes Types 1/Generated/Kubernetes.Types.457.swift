import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1WorkloadPodGroupGangSchedulingPolicy: Hashable, Sendable, JSON.Coded {
        @Named("minCount")
        public var minCount: Int32?

        public init(minCount: Int32? = nil) {
            self.minCount = minCount
        }
    }
}
