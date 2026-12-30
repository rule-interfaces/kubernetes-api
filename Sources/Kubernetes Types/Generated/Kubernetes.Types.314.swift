public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceClaim: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1beta2DeviceClaimConfiguration]?
        public var constraints: [Kubernetes.ResourceV1beta2DeviceConstraint]?
        public var requests: [Kubernetes.ResourceV1beta2DeviceRequest]?

        public init(
            config: [Kubernetes.ResourceV1beta2DeviceClaimConfiguration]? = nil,
            constraints: [Kubernetes.ResourceV1beta2DeviceConstraint]? = nil,
            requests: [Kubernetes.ResourceV1beta2DeviceRequest]? = nil
        ) {
            self.config = config
            self.constraints = constraints
            self.requests = requests
        }
    }
}
