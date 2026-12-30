import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1AWSElasticBlockStoreVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("volumeID")
        public var volumeId: String
        @Named("fsType")
        public var fsType: String?
        public var partition: Int32?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(volumeId: String, fsType: String? = nil, partition: Int32? = nil, readOnly: Bool? = nil) {
            self.volumeId = volumeId
            self.fsType = fsType
            self.partition = partition
            self.readOnly = readOnly
        }
    }
}
