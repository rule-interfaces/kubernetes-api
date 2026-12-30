import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceCounterConsumption: Hashable, Sendable, JSON.Coded {
        @Named("counterSet")
        public var counterSet: String
        public var counters: [String: Kubernetes.ResourceV1beta2CounterRequirement]
        @Named("compatibilityGroups")
        public var compatibilityGroups: [String]?

        public init(counterSet: String, counters: [String: Kubernetes.ResourceV1beta2CounterRequirement], compatibilityGroups: [String]? = nil) {
            self.counterSet = counterSet
            self.counters = counters
            self.compatibilityGroups = compatibilityGroups
        }
    }
}
