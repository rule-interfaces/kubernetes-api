import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ISCSIVolumeSource: Hashable, Sendable, JSON.Coded {
        public var iqn: String
        @Named("targetPortal")
        public var targetPortal: String
        @Named("chapAuthDiscovery")
        public var chapAuthDiscovery: Bool?
        @Named("chapAuthSession")
        public var chapAuthSession: Bool?
        @Named("fsType")
        public var fsType: String?
        @Named("initiatorName")
        public var initiatorName: String?
        @Named("iscsiInterface")
        public var iscsiInterface: String?
        public var lun: Int32?
        public var portals: [String]?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1LocalObjectReference?

        public init(
            iqn: String,
            targetPortal: String,
            chapAuthDiscovery: Bool? = nil,
            chapAuthSession: Bool? = nil,
            fsType: String? = nil,
            initiatorName: String? = nil,
            iscsiInterface: String? = nil,
            lun: Int32? = nil,
            portals: [String]? = nil,
            readOnly: Bool? = nil,
            secretRef: Kubernetes.CoreV1LocalObjectReference? = nil
        ) {
            self.iqn = iqn
            self.targetPortal = targetPortal
            self.chapAuthDiscovery = chapAuthDiscovery
            self.chapAuthSession = chapAuthSession
            self.fsType = fsType
            self.initiatorName = initiatorName
            self.iscsiInterface = iscsiInterface
            self.lun = lun
            self.portals = portals
            self.readOnly = readOnly
            self.secretRef = secretRef
        }
    }
}
