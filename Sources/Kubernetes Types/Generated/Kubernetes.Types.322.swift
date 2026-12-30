import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeAttachmentSource: Hashable, Sendable, JSON.Coded {
        @Named("inlineVolumeSpec")
        public var inlineVolumeSpec: Kubernetes.CoreV1PersistentVolumeSpec?
        @Named("persistentVolumeName")
        public var persistentVolumeName: String?

        @inline(never)
        public init(inlineVolumeSpec: Kubernetes.CoreV1PersistentVolumeSpec? = nil, persistentVolumeName: String? = nil) {
            self.inlineVolumeSpec = inlineVolumeSpec
            self.persistentVolumeName = persistentVolumeName
        }
    }
}
