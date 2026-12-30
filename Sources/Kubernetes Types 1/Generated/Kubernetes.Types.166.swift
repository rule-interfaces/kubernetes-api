import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1AzureDiskVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("diskName")
        public var diskName: String
        @Named("diskURI")
        public var diskUri: String
        @Named("cachingMode")
        public var cachingMode: String?
        @Named("fsType")
        public var fsType: String?
        public var kind: String?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(diskName: String, diskUri: String, cachingMode: String? = nil, fsType: String? = nil, kind: String? = nil, readOnly: Bool? = nil) {
            self.diskName = diskName
            self.diskUri = diskUri
            self.cachingMode = cachingMode
            self.fsType = fsType
            self.kind = kind
            self.readOnly = readOnly
        }
    }
}
