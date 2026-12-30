public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeClaimTemplate: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.CoreV1PersistentVolumeClaimSpec
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(spec: Kubernetes.CoreV1PersistentVolumeClaimSpec, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.spec = spec
            self.metadata = metadata
        }
    }
}
