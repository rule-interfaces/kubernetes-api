import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ComponentStatus: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var conditions: [Kubernetes.CoreV1ComponentCondition]?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(apiVersion: String? = nil, conditions: [Kubernetes.CoreV1ComponentCondition]? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.apiVersion = apiVersion
            self.conditions = conditions
            self.kind = kind
            self.metadata = metadata
        }
    }
}
