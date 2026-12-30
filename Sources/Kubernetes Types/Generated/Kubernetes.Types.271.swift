import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1CSINodeStatus: Hashable, Sendable, JSON.Coded {
        @Named("storageHealth")
        public var storageHealth: [Kubernetes.StorageV1StorageHealth]?

        public init(storageHealth: [Kubernetes.StorageV1StorageHealth]? = nil) {
            self.storageHealth = storageHealth
        }
    }
}
