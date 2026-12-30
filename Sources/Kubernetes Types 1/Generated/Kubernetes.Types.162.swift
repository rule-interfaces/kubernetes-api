import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeSystemInfo: Hashable, Sendable, JSON.Coded {
        public var architecture: String
        @Named("bootID")
        public var bootId: String
        @Named("containerRuntimeVersion")
        public var containerRuntimeVersion: String
        @Named("kernelVersion")
        public var kernelVersion: String
        @Named("kubeProxyVersion")
        public var kubeProxyVersion: String
        @Named("kubeletVersion")
        public var kubeletVersion: String
        @Named("machineID")
        public var machineId: String
        @Named("operatingSystem")
        public var operatingSystem: String
        @Named("osImage")
        public var osImage: String
        @Named("systemUUID")
        public var systemUuid: String
        @Named("runningInUserNamespace")
        public var runningInUserNamespace: Bool?
        public var swap: Kubernetes.CoreV1NodeSwapStatus?

        public init(
            architecture: String,
            bootId: String,
            containerRuntimeVersion: String,
            kernelVersion: String,
            kubeProxyVersion: String,
            kubeletVersion: String,
            machineId: String,
            operatingSystem: String,
            osImage: String,
            systemUuid: String,
            runningInUserNamespace: Bool? = nil,
            swap: Kubernetes.CoreV1NodeSwapStatus? = nil
        ) {
            self.architecture = architecture
            self.bootId = bootId
            self.containerRuntimeVersion = containerRuntimeVersion
            self.kernelVersion = kernelVersion
            self.kubeProxyVersion = kubeProxyVersion
            self.kubeletVersion = kubeletVersion
            self.machineId = machineId
            self.operatingSystem = operatingSystem
            self.osImage = osImage
            self.systemUuid = systemUuid
            self.runningInUserNamespace = runningInUserNamespace
            self.swap = swap
        }
    }
}
