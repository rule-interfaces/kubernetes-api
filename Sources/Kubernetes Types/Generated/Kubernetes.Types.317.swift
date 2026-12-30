public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2CounterSet: Hashable, Sendable, JSON.Coded {
        public var counters: [String: Kubernetes.ResourceV1beta2Counter]
        public var name: String

        public init(counters: [String: Kubernetes.ResourceV1beta2Counter], name: String) {
            self.counters = counters
            self.name = name
        }
    }
}
