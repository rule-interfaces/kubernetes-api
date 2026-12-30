import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ResourceClaimStatus: Hashable, Sendable, JSON.Coded {
        public var allocation: Kubernetes.ResourceV1beta2AllocationResult?
        public var devices: [Kubernetes.ResourceV1beta2AllocatedDeviceStatus]?
        @Named("reservedFor")
        public var reservedFor: [Kubernetes.ResourceV1beta2ResourceClaimConsumerReference]?

        public init(
            allocation: Kubernetes.ResourceV1beta2AllocationResult? = nil,
            devices: [Kubernetes.ResourceV1beta2AllocatedDeviceStatus]? = nil,
            reservedFor: [Kubernetes.ResourceV1beta2ResourceClaimConsumerReference]? = nil
        ) {
            self.allocation = allocation
            self.devices = devices
            self.reservedFor = reservedFor
        }
    }
}
