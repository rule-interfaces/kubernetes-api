import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeV1Scheduling: Hashable, Sendable, JSON.Coded {
        @Named("nodeSelector")
        public var nodeSelector: [String: String]?
        public var tolerations: [Kubernetes.CoreV1Toleration]?

        public init(nodeSelector: [String: String]? = nil, tolerations: [Kubernetes.CoreV1Toleration]? = nil) {
            self.nodeSelector = nodeSelector
            self.tolerations = tolerations
        }
    }
}
