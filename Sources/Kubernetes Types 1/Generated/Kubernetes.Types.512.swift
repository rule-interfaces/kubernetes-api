import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2CounterSetConsumption: Hashable, Sendable, JSON.Coded {
        @Named("counterSet")
        public var counterSet: String
        public var counters: [String: String]

        public init(counterSet: String, counters: [String: String]) {
            self.counterSet = counterSet
            self.counters = counters
        }
    }
}
