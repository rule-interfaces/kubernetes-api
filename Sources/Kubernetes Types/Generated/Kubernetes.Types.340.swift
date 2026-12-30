import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceCapacity: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("requestPolicy")
        public var requestPolicy: Kubernetes.ResourceV1CapacityRequestPolicy?

        public init(value: String, requestPolicy: Kubernetes.ResourceV1CapacityRequestPolicy? = nil) {
            self.value = value
            self.requestPolicy = requestPolicy
        }
    }
}
