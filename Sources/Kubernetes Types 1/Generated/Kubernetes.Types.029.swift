public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NamespaceSpec: Hashable, Sendable, JSON.Coded {
        public var finalizers: [String]?

        public init(finalizers: [String]? = nil) {
            self.finalizers = finalizers
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NamespaceStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.CoreV1NamespaceCondition]?
        public var phase: String?

        public init(conditions: [Kubernetes.CoreV1NamespaceCondition]? = nil, phase: String? = nil) {
            self.conditions = conditions
            self.phase = phase
        }
    }
}
