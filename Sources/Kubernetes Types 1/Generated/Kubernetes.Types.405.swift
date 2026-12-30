public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceClaimConfiguration: Hashable, Sendable, JSON.Coded {
        public var opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration?
        public var requests: [String]?

        public init(opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration? = nil, requests: [String]? = nil) {
            self.opaque = opaque
            self.requests = requests
        }
    }
}
