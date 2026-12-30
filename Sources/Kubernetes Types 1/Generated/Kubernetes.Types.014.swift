import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeClaimStatus: Hashable, Sendable, JSON.Coded {
        @Named("accessModes")
        public var accessModes: [String]?
        @Named("allocatedResourceStatuses")
        public var allocatedResourceStatuses: [String: String]?
        @Named("allocatedResources")
        public var allocatedResources: [String: String]?
        public var capacity: [String: String]?
        public var conditions: [Kubernetes.CoreV1PersistentVolumeClaimCondition]?
        @Named("currentVolumeAttributesClassName")
        public var currentVolumeAttributesClassName: String?
        @Named("healthStatus")
        public var healthStatus: Kubernetes.CoreV1VolumeHealthStatus?
        @Named("modifyVolumeStatus")
        public var modifyVolumeStatus: Kubernetes.CoreV1ModifyVolumeStatus?
        public var phase: String?

        public init(
            accessModes: [String]? = nil,
            allocatedResourceStatuses: [String: String]? = nil,
            allocatedResources: [String: String]? = nil,
            capacity: [String: String]? = nil,
            conditions: [Kubernetes.CoreV1PersistentVolumeClaimCondition]? = nil,
            currentVolumeAttributesClassName: String? = nil,
            healthStatus: Kubernetes.CoreV1VolumeHealthStatus? = nil,
            modifyVolumeStatus: Kubernetes.CoreV1ModifyVolumeStatus? = nil,
            phase: String? = nil
        ) {
            self.accessModes = accessModes
            self.allocatedResourceStatuses = allocatedResourceStatuses
            self.allocatedResources = allocatedResources
            self.capacity = capacity
            self.conditions = conditions
            self.currentVolumeAttributesClassName = currentVolumeAttributesClassName
            self.healthStatus = healthStatus
            self.modifyVolumeStatus = modifyVolumeStatus
            self.phase = phase
        }
    }
}
