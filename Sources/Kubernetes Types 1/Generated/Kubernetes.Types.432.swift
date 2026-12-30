import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EnvVarSource: Hashable, Sendable, JSON.Coded {
        @Named("configMapKeyRef")
        public var configMapKeyRef: Kubernetes.CoreV1ConfigMapKeySelector?
        @Named("fieldRef")
        public var fieldRef: Kubernetes.CoreV1ObjectFieldSelector?
        @Named("fileKeyRef")
        public var fileKeyRef: Kubernetes.CoreV1FileKeySelector?
        @Named("resourceFieldRef")
        public var resourceFieldRef: Kubernetes.CoreV1ResourceFieldSelector?
        @Named("secretKeyRef")
        public var secretKeyRef: Kubernetes.CoreV1SecretKeySelector?

        public init(
            configMapKeyRef: Kubernetes.CoreV1ConfigMapKeySelector? = nil,
            fieldRef: Kubernetes.CoreV1ObjectFieldSelector? = nil,
            fileKeyRef: Kubernetes.CoreV1FileKeySelector? = nil,
            resourceFieldRef: Kubernetes.CoreV1ResourceFieldSelector? = nil,
            secretKeyRef: Kubernetes.CoreV1SecretKeySelector? = nil
        ) {
            self.configMapKeyRef = configMapKeyRef
            self.fieldRef = fieldRef
            self.fileKeyRef = fileKeyRef
            self.resourceFieldRef = resourceFieldRef
            self.secretKeyRef = secretKeyRef
        }
    }
}
