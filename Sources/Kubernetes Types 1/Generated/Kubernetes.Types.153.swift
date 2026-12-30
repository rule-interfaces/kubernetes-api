import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeConfigSource: Hashable, Sendable, JSON.Coded {
        @Named("configMap")
        public var configMap: Kubernetes.CoreV1ConfigMapNodeConfigSource?

        public init(configMap: Kubernetes.CoreV1ConfigMapNodeConfigSource? = nil) {
            self.configMap = configMap
        }
    }
}
