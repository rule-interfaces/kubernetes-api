import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EnvVar: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String?
        @Named("valueFrom")
        public var valueFrom: Kubernetes.CoreV1EnvVarSource?

        public init(name: String, value: String? = nil, valueFrom: Kubernetes.CoreV1EnvVarSource? = nil) {
            self.name = name
            self.value = value
            self.valueFrom = valueFrom
        }
    }
}
