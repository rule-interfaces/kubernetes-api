import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VsphereVirtualDiskVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("volumePath")
        public var volumePath: String
        @Named("fsType")
        public var fsType: String?
        @Named("storagePolicyID")
        public var storagePolicyId: String?
        @Named("storagePolicyName")
        public var storagePolicyName: String?

        public init(volumePath: String, fsType: String? = nil, storagePolicyId: String? = nil, storagePolicyName: String? = nil) {
            self.volumePath = volumePath
            self.fsType = fsType
            self.storagePolicyId = storagePolicyId
            self.storagePolicyName = storagePolicyName
        }
    }
}
