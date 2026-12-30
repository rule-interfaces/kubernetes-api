import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EnvFromSource: Hashable, Sendable, JSON.Coded {
        @Named("configMapRef")
        public var configMapRef: Kubernetes.CoreV1ConfigMapEnvSource?
        public var prefix: String?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1SecretEnvSource?

        public init(configMapRef: Kubernetes.CoreV1ConfigMapEnvSource? = nil, prefix: String? = nil, secretRef: Kubernetes.CoreV1SecretEnvSource? = nil) {
            self.configMapRef = configMapRef
            self.prefix = prefix
            self.secretRef = secretRef
        }
    }
}
