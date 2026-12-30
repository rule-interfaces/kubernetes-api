import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EphemeralContainer: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var args: [String]?
        public var command: [String]?
        public var env: [Kubernetes.CoreV1EnvVar]?
        @Named("envFrom")
        public var envFrom: [Kubernetes.CoreV1EnvFromSource]?
        @Named("hostCgroupNamespace")
        public var hostCgroupNamespace: Bool?
        public var image: String?
        @Named("imagePullPolicy")
        public var imagePullPolicy: String?
        public var lifecycle: Kubernetes.CoreV1Lifecycle?
        @Named("livenessProbe")
        public var livenessProbe: Kubernetes.CoreV1Probe?
        public var ports: [Kubernetes.CoreV1ContainerPort]?
        @Named("readinessProbe")
        public var readinessProbe: Kubernetes.CoreV1Probe?
        @Named("resizePolicy")
        public var resizePolicy: [Kubernetes.CoreV1ContainerResizePolicy]?
        public var resources: Kubernetes.CoreV1ResourceRequirements?
        @Named("restartPolicy")
        public var restartPolicy: String?
        @Named("restartPolicyRules")
        public var restartPolicyRules: [Kubernetes.CoreV1ContainerRestartRule]?
        @Named("securityContext")
        public var securityContext: Kubernetes.CoreV1SecurityContext?
        @Named("startupProbe")
        public var startupProbe: Kubernetes.CoreV1Probe?
        public var stdin: Bool?
        @Named("stdinOnce")
        public var stdinOnce: Bool?
        @Named("targetContainerName")
        public var targetContainerName: String?
        @Named("terminationMessagePath")
        public var terminationMessagePath: String?
        @Named("terminationMessagePolicy")
        public var terminationMessagePolicy: String?
        public var tty: Bool?
        @Named("volumeDevices")
        public var volumeDevices: [Kubernetes.CoreV1VolumeDevice]?
        @Named("volumeMounts")
        public var volumeMounts: [Kubernetes.CoreV1VolumeMount]?
        @Named("workingDir")
        public var workingDir: String?

        @inline(never)
        public init(
            name: String,
            args: [String]? = nil,
            command: [String]? = nil,
            env: [Kubernetes.CoreV1EnvVar]? = nil,
            envFrom: [Kubernetes.CoreV1EnvFromSource]? = nil,
            hostCgroupNamespace: Bool? = nil,
            image: String? = nil,
            imagePullPolicy: String? = nil,
            lifecycle: Kubernetes.CoreV1Lifecycle? = nil,
            livenessProbe: Kubernetes.CoreV1Probe? = nil,
            ports: [Kubernetes.CoreV1ContainerPort]? = nil,
            readinessProbe: Kubernetes.CoreV1Probe? = nil,
            resizePolicy: [Kubernetes.CoreV1ContainerResizePolicy]? = nil,
            resources: Kubernetes.CoreV1ResourceRequirements? = nil,
            restartPolicy: String? = nil,
            restartPolicyRules: [Kubernetes.CoreV1ContainerRestartRule]? = nil,
            securityContext: Kubernetes.CoreV1SecurityContext? = nil,
            startupProbe: Kubernetes.CoreV1Probe? = nil,
            stdin: Bool? = nil,
            stdinOnce: Bool? = nil,
            targetContainerName: String? = nil,
            terminationMessagePath: String? = nil,
            terminationMessagePolicy: String? = nil,
            tty: Bool? = nil,
            volumeDevices: [Kubernetes.CoreV1VolumeDevice]? = nil,
            volumeMounts: [Kubernetes.CoreV1VolumeMount]? = nil,
            workingDir: String? = nil
        ) {
            self.name = name
            self.args = args
            self.command = command
            self.env = env
            self.envFrom = envFrom
            self.hostCgroupNamespace = hostCgroupNamespace
            self.image = image
            self.imagePullPolicy = imagePullPolicy
            self.lifecycle = lifecycle
            self.livenessProbe = livenessProbe
            self.ports = ports
            self.readinessProbe = readinessProbe
            self.resizePolicy = resizePolicy
            self.resources = resources
            self.restartPolicy = restartPolicy
            self.restartPolicyRules = restartPolicyRules
            self.securityContext = securityContext
            self.startupProbe = startupProbe
            self.stdin = stdin
            self.stdinOnce = stdinOnce
            self.targetContainerName = targetContainerName
            self.terminationMessagePath = terminationMessagePath
            self.terminationMessagePolicy = terminationMessagePolicy
            self.tty = tty
            self.volumeDevices = volumeDevices
            self.volumeMounts = volumeMounts
            self.workingDir = workingDir
        }
    }
}
