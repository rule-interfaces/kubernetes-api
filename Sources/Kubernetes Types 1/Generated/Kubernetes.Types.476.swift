import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1CounterRequirement: Hashable, Sendable, JSON.Coded {
        public var value: String?
        @Named("valueFrom")
        public var valueFrom: Kubernetes.ResourceV1CounterValueFrom?

        public init(value: String? = nil, valueFrom: Kubernetes.ResourceV1CounterValueFrom? = nil) {
            self.value = value
            self.valueFrom = valueFrom
        }
    }
}
