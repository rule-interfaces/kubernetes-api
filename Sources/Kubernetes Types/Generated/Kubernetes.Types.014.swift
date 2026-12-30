import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodSpec: Hashable, Sendable, JSON.Coded {
        public var containers: [Kubernetes.CoreV1Container]
        @Named("activeDeadlineSeconds")
        public var activeDeadlineSeconds: Int64?
        public var affinity: Kubernetes.CoreV1Affinity?
        @Named("automountServiceAccountToken")
        public var automountServiceAccountToken: Bool?
        @Named("dnsConfig")
        public var dnsConfig: Kubernetes.CoreV1PodDNSConfig?
        @Named("dnsPolicy")
        public var dnsPolicy: String?
        @Named("enableServiceLinks")
        public var enableServiceLinks: Bool?
        @Named("ephemeralContainers")
        public var ephemeralContainers: [Kubernetes.CoreV1EphemeralContainer]?
        @Named("evictionResponders")
        public var evictionResponders: [Kubernetes.CoreV1EvictionResponder]?
        @Named("hostAliases")
        public var hostAliases: [Kubernetes.CoreV1HostAlias]?
        @Named("hostIPC")
        public var hostIpc: Bool?
        @Named("hostNetwork")
        public var hostNetwork: Bool?
        @Named("hostPID")
        public var hostPid: Bool?
        @Named("hostUsers")
        public var hostUsers: Bool?
        public var hostname: String?
        @Named("hostnameOverride")
        public var hostnameOverride: String?
        @Named("imagePullSecrets")
        public var imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]?
        @Named("initContainers")
        public var initContainers: [Kubernetes.CoreV1Container]?
        @Named("nodeName")
        public var nodeName: String?
        @Named("nodeSelector")
        public var nodeSelector: [String: String]?
        public var os: Kubernetes.CoreV1PodOS?
        public var overhead: [String: String]?
        @Named("podNetwork")
        public var podNetwork: String?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var priority: Int32?
        @Named("priorityClassName")
        public var priorityClassName: String?
        @Named("readinessGates")
        public var readinessGates: [Kubernetes.CoreV1PodReadinessGate]?
        @Named("resourceClaims")
        public var resourceClaims: [Kubernetes.CoreV1PodResourceClaim]?
        public var resources: Kubernetes.CoreV1ResourceRequirements?
        @Named("restartPolicy")
        public var restartPolicy: String?
        @Named("runtimeClassName")
        public var runtimeClassName: String?
        @Named("schedulerName")
        public var schedulerName: String?
        @Named("schedulingGates")
        public var schedulingGates: [Kubernetes.CoreV1PodSchedulingGate]?
        @Named("schedulingGroup")
        public var schedulingGroup: Kubernetes.CoreV1PodSchedulingGroup?
        @Named("securityContext")
        public var securityContext: Kubernetes.CoreV1PodSecurityContext?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("serviceAccountName")
        public var serviceAccountName: String?
        @Named("setHostnameAsFQDN")
        public var setHostnameAsFqdn: Bool?
        @Named("shareProcessNamespace")
        public var shareProcessNamespace: Bool?
        public var subdomain: String?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Int64?
        public var tolerations: [Kubernetes.CoreV1Toleration]?
        @Named("topologySpreadConstraints")
        public var topologySpreadConstraints: [Kubernetes.CoreV1TopologySpreadConstraint]?
        public var volumes: [Kubernetes.CoreV1Volume]?

        @inline(never)
        public init(
            containers: [Kubernetes.CoreV1Container],
            activeDeadlineSeconds: Int64? = nil,
            affinity: Kubernetes.CoreV1Affinity? = nil,
            automountServiceAccountToken: Bool? = nil,
            dnsConfig: Kubernetes.CoreV1PodDNSConfig? = nil,
            dnsPolicy: String? = nil,
            enableServiceLinks: Bool? = nil,
            ephemeralContainers: [Kubernetes.CoreV1EphemeralContainer]? = nil,
            evictionResponders: [Kubernetes.CoreV1EvictionResponder]? = nil,
            hostAliases: [Kubernetes.CoreV1HostAlias]? = nil,
            hostIpc: Bool? = nil,
            hostNetwork: Bool? = nil,
            hostPid: Bool? = nil,
            hostUsers: Bool? = nil,
            hostname: String? = nil,
            hostnameOverride: String? = nil,
            imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
            initContainers: [Kubernetes.CoreV1Container]? = nil,
            nodeName: String? = nil,
            nodeSelector: [String: String]? = nil,
            os: Kubernetes.CoreV1PodOS? = nil,
            overhead: [String: String]? = nil,
            podNetwork: String? = nil,
            preemptionPolicy: String? = nil,
            priority: Int32? = nil,
            priorityClassName: String? = nil,
            readinessGates: [Kubernetes.CoreV1PodReadinessGate]? = nil,
            resourceClaims: [Kubernetes.CoreV1PodResourceClaim]? = nil,
            resources: Kubernetes.CoreV1ResourceRequirements? = nil,
            restartPolicy: String? = nil,
            runtimeClassName: String? = nil,
            schedulerName: String? = nil,
            schedulingGates: [Kubernetes.CoreV1PodSchedulingGate]? = nil,
            schedulingGroup: Kubernetes.CoreV1PodSchedulingGroup? = nil,
            securityContext: Kubernetes.CoreV1PodSecurityContext? = nil,
            serviceAccount: String? = nil,
            serviceAccountName: String? = nil,
            setHostnameAsFqdn: Bool? = nil,
            shareProcessNamespace: Bool? = nil,
            subdomain: String? = nil,
            terminationGracePeriodSeconds: Int64? = nil,
            tolerations: [Kubernetes.CoreV1Toleration]? = nil,
            topologySpreadConstraints: [Kubernetes.CoreV1TopologySpreadConstraint]? = nil,
            volumes: [Kubernetes.CoreV1Volume]? = nil
        ) {
            self.containers = containers
            self.activeDeadlineSeconds = activeDeadlineSeconds
            self.affinity = affinity
            self.automountServiceAccountToken = automountServiceAccountToken
            self.dnsConfig = dnsConfig
            self.dnsPolicy = dnsPolicy
            self.enableServiceLinks = enableServiceLinks
            self.ephemeralContainers = ephemeralContainers
            self.evictionResponders = evictionResponders
            self.hostAliases = hostAliases
            self.hostIpc = hostIpc
            self.hostNetwork = hostNetwork
            self.hostPid = hostPid
            self.hostUsers = hostUsers
            self.hostname = hostname
            self.hostnameOverride = hostnameOverride
            self.imagePullSecrets = imagePullSecrets
            self.initContainers = initContainers
            self.nodeName = nodeName
            self.nodeSelector = nodeSelector
            self.os = os
            self.overhead = overhead
            self.podNetwork = podNetwork
            self.preemptionPolicy = preemptionPolicy
            self.priority = priority
            self.priorityClassName = priorityClassName
            self.readinessGates = readinessGates
            self.resourceClaims = resourceClaims
            self.resources = resources
            self.restartPolicy = restartPolicy
            self.runtimeClassName = runtimeClassName
            self.schedulerName = schedulerName
            self.schedulingGates = schedulingGates
            self.schedulingGroup = schedulingGroup
            self.securityContext = securityContext
            self.serviceAccount = serviceAccount
            self.serviceAccountName = serviceAccountName
            self.setHostnameAsFqdn = setHostnameAsFqdn
            self.shareProcessNamespace = shareProcessNamespace
            self.subdomain = subdomain
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
            self.tolerations = tolerations
            self.topologySpreadConstraints = topologySpreadConstraints
            self.volumes = volumes
        }
    }
}
