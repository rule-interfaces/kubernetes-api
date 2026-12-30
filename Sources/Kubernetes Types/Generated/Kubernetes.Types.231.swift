public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ResourceClaimSpec: Hashable, Sendable, JSON.Coded {
        public var devices: Kubernetes.ResourceV1beta2DeviceClaim?

        public init(devices: Kubernetes.ResourceV1beta2DeviceClaim? = nil) {
            self.devices = devices
        }
    }
}
