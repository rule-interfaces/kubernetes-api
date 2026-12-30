public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceClaim: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1DeviceClaimConfiguration]?
        public var constraints: [Kubernetes.ResourceV1DeviceConstraint]?
        public var requests: [Kubernetes.ResourceV1DeviceRequest]?

        public init(
            config: [Kubernetes.ResourceV1DeviceClaimConfiguration]? = nil,
            constraints: [Kubernetes.ResourceV1DeviceConstraint]? = nil,
            requests: [Kubernetes.ResourceV1DeviceRequest]? = nil
        ) {
            self.config = config
            self.constraints = constraints
            self.requests = requests
        }
    }
}
