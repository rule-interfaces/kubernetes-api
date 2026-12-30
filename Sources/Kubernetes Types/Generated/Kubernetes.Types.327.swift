import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SecurityContext: Hashable, Sendable, JSON.Coded {
        @Named("allowPrivilegeEscalation")
        public var allowPrivilegeEscalation: Bool?
        @Named("appArmorProfile")
        public var appArmorProfile: Kubernetes.CoreV1AppArmorProfile?
        public var capabilities: Kubernetes.CoreV1Capabilities?
        @Named("cgroupOptions")
        public var cgroupOptions: Kubernetes.CoreV1CgroupOptions?
        public var privileged: Bool?
        @Named("procMount")
        public var procMount: String?
        @Named("readOnlyRootFilesystem")
        public var readOnlyRootFilesystem: Bool?
        @Named("runAsGroup")
        public var runAsGroup: Int64?
        @Named("runAsNonRoot")
        public var runAsNonRoot: Bool?
        @Named("runAsUser")
        public var runAsUser: Int64?
        @Named("seLinuxOptions")
        public var seLinuxOptions: Kubernetes.CoreV1SELinuxOptions?
        @Named("seccompProfile")
        public var seccompProfile: Kubernetes.CoreV1SeccompProfile?
        @Named("windowsOptions")
        public var windowsOptions: Kubernetes.CoreV1WindowsSecurityContextOptions?

        public init(
            allowPrivilegeEscalation: Bool? = nil,
            appArmorProfile: Kubernetes.CoreV1AppArmorProfile? = nil,
            capabilities: Kubernetes.CoreV1Capabilities? = nil,
            cgroupOptions: Kubernetes.CoreV1CgroupOptions? = nil,
            privileged: Bool? = nil,
            procMount: String? = nil,
            readOnlyRootFilesystem: Bool? = nil,
            runAsGroup: Int64? = nil,
            runAsNonRoot: Bool? = nil,
            runAsUser: Int64? = nil,
            seLinuxOptions: Kubernetes.CoreV1SELinuxOptions? = nil,
            seccompProfile: Kubernetes.CoreV1SeccompProfile? = nil,
            windowsOptions: Kubernetes.CoreV1WindowsSecurityContextOptions? = nil
        ) {
            self.allowPrivilegeEscalation = allowPrivilegeEscalation
            self.appArmorProfile = appArmorProfile
            self.capabilities = capabilities
            self.cgroupOptions = cgroupOptions
            self.privileged = privileged
            self.procMount = procMount
            self.readOnlyRootFilesystem = readOnlyRootFilesystem
            self.runAsGroup = runAsGroup
            self.runAsNonRoot = runAsNonRoot
            self.runAsUser = runAsUser
            self.seLinuxOptions = seLinuxOptions
            self.seccompProfile = seccompProfile
            self.windowsOptions = windowsOptions
        }
    }
}
