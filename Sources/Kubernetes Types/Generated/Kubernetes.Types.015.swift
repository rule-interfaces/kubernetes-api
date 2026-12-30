public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodStatus: Hashable, Sendable, JSON.Coded {
        @Named("allocatedResources")
        public var allocatedResources: [String: String]?
        public var conditions: [Kubernetes.CoreV1PodCondition]?
        @Named("containerStatuses")
        public var containerStatuses: [Kubernetes.CoreV1ContainerStatus]?
        @Named("ephemeralContainerStatuses")
        public var ephemeralContainerStatuses: [Kubernetes.CoreV1ContainerStatus]?
        @Named("extendedResourceClaimStatus")
        public var extendedResourceClaimStatus: Kubernetes.CoreV1PodExtendedResourceClaimStatus?
        @Named("extraNodeAllocatableResources")
        public var extraNodeAllocatableResources: [Kubernetes.CoreV1ExtraNodeAllocatableResource]?
        @Named("hostIP")
        public var hostIp: String?
        @Named("hostIPs")
        public var hostIps: [Kubernetes.CoreV1HostIP]?
        @Named("initContainerStatuses")
        public var initContainerStatuses: [Kubernetes.CoreV1ContainerStatus]?
        public var message: String?
        @Named("nominatedNodeName")
        public var nominatedNodeName: String?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        public var phase: String?
        @Named("podIP")
        public var podIp: String?
        @Named("podIPs")
        public var podIps: [Kubernetes.CoreV1PodIP]?
        @Named("qosClass")
        public var qosClass: String?
        public var reason: String?
        public var resize: String?
        @Named("resourceClaimStatuses")
        public var resourceClaimStatuses: [Kubernetes.CoreV1PodResourceClaimStatus]?
        public var resources: Kubernetes.CoreV1ResourceRequirements?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("volumeStatuses")
        public var volumeStatuses: [Kubernetes.CoreV1PodVolumeStatus]?

        public init(
            allocatedResources: [String: String]? = nil,
            conditions: [Kubernetes.CoreV1PodCondition]? = nil,
            containerStatuses: [Kubernetes.CoreV1ContainerStatus]? = nil,
            ephemeralContainerStatuses: [Kubernetes.CoreV1ContainerStatus]? = nil,
            extendedResourceClaimStatus: Kubernetes.CoreV1PodExtendedResourceClaimStatus? = nil,
            extraNodeAllocatableResources: [Kubernetes.CoreV1ExtraNodeAllocatableResource]? = nil,
            hostIp: String? = nil,
            hostIps: [Kubernetes.CoreV1HostIP]? = nil,
            initContainerStatuses: [Kubernetes.CoreV1ContainerStatus]? = nil,
            message: String? = nil,
            nominatedNodeName: String? = nil,
            observedGeneration: Int64? = nil,
            phase: String? = nil,
            podIp: String? = nil,
            podIps: [Kubernetes.CoreV1PodIP]? = nil,
            qosClass: String? = nil,
            reason: String? = nil,
            resize: String? = nil,
            resourceClaimStatuses: [Kubernetes.CoreV1PodResourceClaimStatus]? = nil,
            resources: Kubernetes.CoreV1ResourceRequirements? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            volumeStatuses: [Kubernetes.CoreV1PodVolumeStatus]? = nil
        ) {
            self.allocatedResources = allocatedResources
            self.conditions = conditions
            self.containerStatuses = containerStatuses
            self.ephemeralContainerStatuses = ephemeralContainerStatuses
            self.extendedResourceClaimStatus = extendedResourceClaimStatus
            self.extraNodeAllocatableResources = extraNodeAllocatableResources
            self.hostIp = hostIp
            self.hostIps = hostIps
            self.initContainerStatuses = initContainerStatuses
            self.message = message
            self.nominatedNodeName = nominatedNodeName
            self.observedGeneration = observedGeneration
            self.phase = phase
            self.podIp = podIp
            self.podIps = podIps
            self.qosClass = qosClass
            self.reason = reason
            self.resize = resize
            self.resourceClaimStatuses = resourceClaimStatuses
            self.resources = resources
            self.startTime = startTime
            self.volumeStatuses = volumeStatuses
        }
    }
}
