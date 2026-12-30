import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1ServiceCIDRStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil) {
            self.conditions = conditions
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeV1Overhead: Hashable, Sendable, JSON.Coded {
        @Named("podFixed")
        public var podFixed: [String: String]?

        public init(podFixed: [String: String]? = nil) {
            self.podFixed = podFixed
        }
    }
}
