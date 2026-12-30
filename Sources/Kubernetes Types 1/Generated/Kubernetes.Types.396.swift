public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1LimitResponse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var queuing: Kubernetes.FlowcontrolV1QueuingConfiguration?

        public init(type: String, queuing: Kubernetes.FlowcontrolV1QueuingConfiguration? = nil) {
            self.type = type
            self.queuing = queuing
        }
    }
}
