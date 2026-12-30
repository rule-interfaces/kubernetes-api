import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodVolumeStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("healthStatus")
        public var healthStatus: Kubernetes.CoreV1VolumeHealthStatus?
        @Named("hostPhase")
        public var hostPhase: String?

        public init(name: String, healthStatus: Kubernetes.CoreV1VolumeHealthStatus? = nil, hostPhase: String? = nil) {
            self.name = name
            self.healthStatus = healthStatus
            self.hostPhase = hostPhase
        }
    }
}
