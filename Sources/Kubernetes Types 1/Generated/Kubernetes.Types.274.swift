public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceSelector: Hashable, Sendable, JSON.Coded {
        public var cel: Kubernetes.ResourceV1beta2CELDeviceSelector?

        public init(cel: Kubernetes.ResourceV1beta2CELDeviceSelector? = nil) {
            self.cel = cel
        }
    }
}
