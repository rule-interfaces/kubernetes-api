import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1QueuingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("handSize")
        public var handSize: Int32?
        @Named("queueLengthLimit")
        public var queueLengthLimit: Int32?
        public var queues: Int32?

        public init(handSize: Int32? = nil, queueLengthLimit: Int32? = nil, queues: Int32? = nil) {
            self.handSize = handSize
            self.queueLengthLimit = queueLengthLimit
            self.queues = queues
        }
    }
}
