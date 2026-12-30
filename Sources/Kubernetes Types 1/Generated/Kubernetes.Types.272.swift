public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceClassConfiguration: Hashable, Sendable, JSON.Coded {
        public var opaque: Kubernetes.ResourceV1beta2OpaqueDeviceConfiguration?

        public init(opaque: Kubernetes.ResourceV1beta2OpaqueDeviceConfiguration? = nil) {
            self.opaque = opaque
        }
    }
}
