import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PhotonPersistentDiskVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("pdID")
        public var pdId: String
        @Named("fsType")
        public var fsType: String?

        public init(pdId: String, fsType: String? = nil) {
            self.pdId = pdId
            self.fsType = fsType
        }
    }
}
