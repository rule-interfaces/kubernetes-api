import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeMountStatus: Hashable, Sendable, JSON.Coded {
        @Named("mountPath")
        public var mountPath: String
        public var name: String
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("recursiveReadOnly")
        public var recursiveReadOnly: String?
        @Named("volumeStatus")
        public var volumeStatus: Kubernetes.CoreV1VolumeStatus?

        public init(mountPath: String, name: String, readOnly: Bool? = nil, recursiveReadOnly: String? = nil, volumeStatus: Kubernetes.CoreV1VolumeStatus? = nil) {
            self.mountPath = mountPath
            self.name = name
            self.readOnly = readOnly
            self.recursiveReadOnly = recursiveReadOnly
            self.volumeStatus = volumeStatus
        }
    }
}
