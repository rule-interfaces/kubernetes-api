public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceAllocationConfiguration: Hashable, Sendable, JSON.Coded {
        public var source: String
        public var opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration?
        public var requests: [String]?

        public init(source: String, opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration? = nil, requests: [String]? = nil) {
            self.source = source
            self.opaque = opaque
            self.requests = requests
        }
    }
}
