import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1FCVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("fsType")
        public var fsType: String?
        public var lun: Int32?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("targetWWNs")
        public var targetWwns: [String]?
        public var wwids: [String]?

        public init(fsType: String? = nil, lun: Int32? = nil, readOnly: Bool? = nil, targetWwns: [String]? = nil, wwids: [String]? = nil) {
            self.fsType = fsType
            self.lun = lun
            self.readOnly = readOnly
            self.targetWwns = targetWwns
            self.wwids = wwids
        }
    }
}
