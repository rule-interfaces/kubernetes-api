import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSIDriverSpec: Hashable, Sendable, JSON.Coded {
        @Named("attachRequired")
        public var attachRequired: Bool?
        @Named("fsGroupPolicy")
        public var fsGroupPolicy: String?
        @Named("nodeAllocatableUpdatePeriodSeconds")
        public var nodeAllocatableUpdatePeriodSeconds: Int64?
        @Named("podInfoOnMount")
        public var podInfoOnMount: Bool?
        @Named("preventPodSchedulingIfMissing")
        public var preventPodSchedulingIfMissing: Bool?
        @Named("requiresRepublish")
        public var requiresRepublish: Bool?
        @Named("seLinuxMount")
        public var seLinuxMount: Bool?
        @Named("serviceAccountTokenInSecrets")
        public var serviceAccountTokenInSecrets: Bool?
        @Named("storageCapacity")
        public var storageCapacity: Bool?
        @Named("tokenRequests")
        public var tokenRequests: [Kubernetes.StorageV1TokenRequest]?
        @Named("volumeLifecycleModes")
        public var volumeLifecycleModes: [String]?

        public init(
            attachRequired: Bool? = nil,
            fsGroupPolicy: String? = nil,
            nodeAllocatableUpdatePeriodSeconds: Int64? = nil,
            podInfoOnMount: Bool? = nil,
            preventPodSchedulingIfMissing: Bool? = nil,
            requiresRepublish: Bool? = nil,
            seLinuxMount: Bool? = nil,
            serviceAccountTokenInSecrets: Bool? = nil,
            storageCapacity: Bool? = nil,
            tokenRequests: [Kubernetes.StorageV1TokenRequest]? = nil,
            volumeLifecycleModes: [String]? = nil
        ) {
            self.attachRequired = attachRequired
            self.fsGroupPolicy = fsGroupPolicy
            self.nodeAllocatableUpdatePeriodSeconds = nodeAllocatableUpdatePeriodSeconds
            self.podInfoOnMount = podInfoOnMount
            self.preventPodSchedulingIfMissing = preventPodSchedulingIfMissing
            self.requiresRepublish = requiresRepublish
            self.seLinuxMount = seLinuxMount
            self.serviceAccountTokenInSecrets = serviceAccountTokenInSecrets
            self.storageCapacity = storageCapacity
            self.tokenRequests = tokenRequests
            self.volumeLifecycleModes = volumeLifecycleModes
        }
    }
}
