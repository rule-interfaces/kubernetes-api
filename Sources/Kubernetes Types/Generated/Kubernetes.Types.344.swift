public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceAllocationResult: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1beta2DeviceAllocationConfiguration]?
        public var results: [Kubernetes.ResourceV1beta2DeviceRequestAllocationResult]?

        public init(config: [Kubernetes.ResourceV1beta2DeviceAllocationConfiguration]? = nil, results: [Kubernetes.ResourceV1beta2DeviceRequestAllocationResult]? = nil) {
            self.config = config
            self.results = results
        }
    }
}
