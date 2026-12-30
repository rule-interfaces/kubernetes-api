import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeSpec: Hashable, Sendable, JSON.Coded {
        @Named("configSource")
        public var configSource: Kubernetes.CoreV1NodeConfigSource?
        @Named("externalID")
        public var externalId: String?
        @Named("podCIDR")
        public var podCidr: String?
        @Named("podCIDRs")
        public var podCidrs: [String]?
        @Named("podPreemptionPolicy")
        public var podPreemptionPolicy: Kubernetes.CoreV1NodePodPreemptionPolicy?
        @Named("providerID")
        public var providerId: String?
        public var taints: [Kubernetes.CoreV1Taint]?
        public var unschedulable: Bool?

        public init(
            configSource: Kubernetes.CoreV1NodeConfigSource? = nil,
            externalId: String? = nil,
            podCidr: String? = nil,
            podCidrs: [String]? = nil,
            podPreemptionPolicy: Kubernetes.CoreV1NodePodPreemptionPolicy? = nil,
            providerId: String? = nil,
            taints: [Kubernetes.CoreV1Taint]? = nil,
            unschedulable: Bool? = nil
        ) {
            self.configSource = configSource
            self.externalId = externalId
            self.podCidr = podCidr
            self.podCidrs = podCidrs
            self.podPreemptionPolicy = podPreemptionPolicy
            self.providerId = providerId
            self.taints = taints
            self.unschedulable = unschedulable
        }
    }
}
