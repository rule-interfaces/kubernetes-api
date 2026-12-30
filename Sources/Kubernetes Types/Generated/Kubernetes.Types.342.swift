import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1Counter: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("consumptionPolicy")
        public var consumptionPolicy: Kubernetes.ResourceV1CapacityRequestPolicy?

        public init(value: String, consumptionPolicy: Kubernetes.ResourceV1CapacityRequestPolicy? = nil) {
            self.value = value
            self.consumptionPolicy = consumptionPolicy
        }
    }
}
