public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceSelector: Hashable, Sendable, JSON.Coded {
        public var cel: Kubernetes.ResourceV1CELDeviceSelector?

        public init(cel: Kubernetes.ResourceV1CELDeviceSelector? = nil) {
            self.cel = cel
        }
    }
}
