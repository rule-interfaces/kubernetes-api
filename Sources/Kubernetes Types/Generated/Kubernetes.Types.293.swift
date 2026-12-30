import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodSecurityContext: Hashable, Sendable, JSON.Coded {
        @Named("appArmorProfile")
        public var appArmorProfile: Kubernetes.CoreV1AppArmorProfile?
        @Named("fsGroup")
        public var fsGroup: Int64?
        @Named("fsGroupChangePolicy")
        public var fsGroupChangePolicy: String?
        @Named("runAsGroup")
        public var runAsGroup: Int64?
        @Named("runAsNonRoot")
        public var runAsNonRoot: Bool?
        @Named("runAsUser")
        public var runAsUser: Int64?
        @Named("seLinuxChangePolicy")
        public var seLinuxChangePolicy: String?
        @Named("seLinuxOptions")
        public var seLinuxOptions: Kubernetes.CoreV1SELinuxOptions?
        @Named("seccompProfile")
        public var seccompProfile: Kubernetes.CoreV1SeccompProfile?
        @Named("supplementalGroups")
        public var supplementalGroups: [Int64]?
        @Named("supplementalGroupsPolicy")
        public var supplementalGroupsPolicy: String?
        public var sysctls: [Kubernetes.CoreV1Sysctl]?
        @Named("windowsOptions")
        public var windowsOptions: Kubernetes.CoreV1WindowsSecurityContextOptions?

        public init(
            appArmorProfile: Kubernetes.CoreV1AppArmorProfile? = nil,
            fsGroup: Int64? = nil,
            fsGroupChangePolicy: String? = nil,
            runAsGroup: Int64? = nil,
            runAsNonRoot: Bool? = nil,
            runAsUser: Int64? = nil,
            seLinuxChangePolicy: String? = nil,
            seLinuxOptions: Kubernetes.CoreV1SELinuxOptions? = nil,
            seccompProfile: Kubernetes.CoreV1SeccompProfile? = nil,
            supplementalGroups: [Int64]? = nil,
            supplementalGroupsPolicy: String? = nil,
            sysctls: [Kubernetes.CoreV1Sysctl]? = nil,
            windowsOptions: Kubernetes.CoreV1WindowsSecurityContextOptions? = nil
        ) {
            self.appArmorProfile = appArmorProfile
            self.fsGroup = fsGroup
            self.fsGroupChangePolicy = fsGroupChangePolicy
            self.runAsGroup = runAsGroup
            self.runAsNonRoot = runAsNonRoot
            self.runAsUser = runAsUser
            self.seLinuxChangePolicy = seLinuxChangePolicy
            self.seLinuxOptions = seLinuxOptions
            self.seccompProfile = seccompProfile
            self.supplementalGroups = supplementalGroups
            self.supplementalGroupsPolicy = supplementalGroupsPolicy
            self.sysctls = sysctls
            self.windowsOptions = windowsOptions
        }
    }
}
