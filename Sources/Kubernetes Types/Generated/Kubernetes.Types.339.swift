public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceAllocationResult: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1DeviceAllocationConfiguration]?
        public var results: [Kubernetes.ResourceV1DeviceRequestAllocationResult]?

        public init(config: [Kubernetes.ResourceV1DeviceAllocationConfiguration]? = nil, results: [Kubernetes.ResourceV1DeviceRequestAllocationResult]? = nil) {
            self.config = config
            self.results = results
        }
    }
}
