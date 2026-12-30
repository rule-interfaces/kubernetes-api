public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceAllocationConfiguration: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var opaque: Kubernetes.ResourceV1beta2OpaqueDeviceConfiguration?
        public var requests: [String]?

        public init(source: String, opaque: Kubernetes.ResourceV1beta2OpaqueDeviceConfiguration? = nil, requests: [String]? = nil) {
            self.source = source
            self.opaque = opaque
            self.requests = requests
        }
    }
}
