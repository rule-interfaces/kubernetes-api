import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1ResourceClaimStatus: Hashable, Sendable, JSON.Coded {
        public var allocation: Kubernetes.ResourceV1AllocationResult?
        public var devices: [Kubernetes.ResourceV1AllocatedDeviceStatus]?
        @Named("reservedFor")
        public var reservedFor: [Kubernetes.ResourceV1ResourceClaimConsumerReference]?

        public init(
            allocation: Kubernetes.ResourceV1AllocationResult? = nil,
            devices: [Kubernetes.ResourceV1AllocatedDeviceStatus]? = nil,
            reservedFor: [Kubernetes.ResourceV1ResourceClaimConsumerReference]? = nil
        ) {
            self.allocation = allocation
            self.devices = devices
            self.reservedFor = reservedFor
        }
    }
}
