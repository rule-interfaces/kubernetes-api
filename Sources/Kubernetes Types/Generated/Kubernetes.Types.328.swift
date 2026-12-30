import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EphemeralVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("volumeClaimTemplate")
        public var volumeClaimTemplate: Kubernetes.CoreV1PersistentVolumeClaimTemplate

        public init(volumeClaimTemplate: Kubernetes.CoreV1PersistentVolumeClaimTemplate) {
            self.volumeClaimTemplate = volumeClaimTemplate
        }
    }
}
