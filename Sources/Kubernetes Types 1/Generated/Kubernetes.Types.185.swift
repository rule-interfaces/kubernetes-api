import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1StorageOSPersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("fsType")
        public var fsType: String?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1ObjectReference?
        @Named("volumeName")
        public var volumeName: String?
        @Named("volumeNamespace")
        public var volumeNamespace: String?

        public init(fsType: String? = nil, readOnly: Bool? = nil, secretRef: Kubernetes.CoreV1ObjectReference? = nil, volumeName: String? = nil, volumeNamespace: String? = nil) {
            self.fsType = fsType
            self.readOnly = readOnly
            self.secretRef = secretRef
            self.volumeName = volumeName
            self.volumeNamespace = volumeNamespace
        }
    }
}
