public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1ScaleSpec: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32?

        public init(replicas: Int32? = nil) {
            self.replicas = replicas
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1ScaleStatus: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32
        public var selector: String?

        public init(replicas: Int32, selector: String? = nil) {
            self.replicas = replicas
            self.selector = selector
        }
    }
}
