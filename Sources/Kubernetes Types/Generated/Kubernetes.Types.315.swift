public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2AllocationResult: Hashable, Sendable, JSON.Coded {
        @Named("allocationTimestamp")
        public var allocationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var devices: Kubernetes.ResourceV1beta2DeviceAllocationResult?
        @Named("nodeSelector")
        public var nodeSelector: Kubernetes.CoreV1NodeSelector?

        public init(
            allocationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            devices: Kubernetes.ResourceV1beta2DeviceAllocationResult? = nil,
            nodeSelector: Kubernetes.CoreV1NodeSelector? = nil
        ) {
            self.allocationTimestamp = allocationTimestamp
            self.devices = devices
            self.nodeSelector = nodeSelector
        }
    }
}
