import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PortworxVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("volumeID")
        public var volumeId: String
        @Named("fsType")
        public var fsType: String?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(volumeId: String, fsType: String? = nil, readOnly: Bool? = nil) {
            self.volumeId = volumeId
            self.fsType = fsType
            self.readOnly = readOnly
        }
    }
}
