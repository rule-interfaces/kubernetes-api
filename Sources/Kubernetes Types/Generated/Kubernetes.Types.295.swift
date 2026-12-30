import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerStatus: Hashable, Sendable, JSON.Coded {
        public var image: String
        @Named("imageID")
        public var imageId: String
        public var name: String
        public var ready: Bool
        @Named("restartCount")
        public var restartCount: Int32
        @Named("allocatedResources")
        public var allocatedResources: [String: String]?
        @Named("allocatedResourcesStatus")
        public var allocatedResourcesStatus: [Kubernetes.CoreV1ResourceStatus]?
        @Named("containerID")
        public var containerId: String?
        @Named("lastState")
        public var lastState: Kubernetes.CoreV1ContainerState?
        public var resources: Kubernetes.CoreV1ResourceRequirements?
        public var started: Bool?
        public var state: Kubernetes.CoreV1ContainerState?
        @Named("stopSignal")
        public var stopSignal: String?
        public var user: Kubernetes.CoreV1ContainerUser?
        @Named("volumeMounts")
        public var volumeMounts: [Kubernetes.CoreV1VolumeMountStatus]?

        public init(
            image: String,
            imageId: String,
            name: String,
            ready: Bool,
            restartCount: Int32,
            allocatedResources: [String: String]? = nil,
            allocatedResourcesStatus: [Kubernetes.CoreV1ResourceStatus]? = nil,
            containerId: String? = nil,
            lastState: Kubernetes.CoreV1ContainerState? = nil,
            resources: Kubernetes.CoreV1ResourceRequirements? = nil,
            started: Bool? = nil,
            state: Kubernetes.CoreV1ContainerState? = nil,
            stopSignal: String? = nil,
            user: Kubernetes.CoreV1ContainerUser? = nil,
            volumeMounts: [Kubernetes.CoreV1VolumeMountStatus]? = nil
        ) {
            self.image = image
            self.imageId = imageId
            self.name = name
            self.ready = ready
            self.restartCount = restartCount
            self.allocatedResources = allocatedResources
            self.allocatedResourcesStatus = allocatedResourcesStatus
            self.containerId = containerId
            self.lastState = lastState
            self.resources = resources
            self.started = started
            self.state = state
            self.stopSignal = stopSignal
            self.user = user
            self.volumeMounts = volumeMounts
        }
    }
}
