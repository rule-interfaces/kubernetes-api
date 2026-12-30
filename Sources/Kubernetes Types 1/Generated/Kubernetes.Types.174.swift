import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1GCEPersistentDiskVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("pdName")
        public var pdName: String
        @Named("fsType")
        public var fsType: String?
        public var partition: Int32?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(pdName: String, fsType: String? = nil, partition: Int32? = nil, readOnly: Bool? = nil) {
            self.pdName = pdName
            self.fsType = fsType
            self.partition = partition
            self.readOnly = readOnly
        }
    }
}
