import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionRequestStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("observedGeneration")
        public var observedGeneration: Int64?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil, observedGeneration: Int64? = nil) {
            self.conditions = conditions
            self.observedGeneration = observedGeneration
        }
    }
}
