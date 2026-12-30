public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceClassConfiguration: Hashable, Sendable, JSON.Coded {
        public var opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration?

        public init(opaque: Kubernetes.ResourceV1OpaqueDeviceConfiguration? = nil) {
            self.opaque = opaque
        }
    }
}
