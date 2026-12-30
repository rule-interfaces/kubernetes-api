public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerStateWaiting: Hashable, Sendable, JSON.Coded {
        public var message: String?
        public var reason: String?

        public init(message: String? = nil, reason: String? = nil) {
            self.message = message
            self.reason = reason
        }
    }
}
