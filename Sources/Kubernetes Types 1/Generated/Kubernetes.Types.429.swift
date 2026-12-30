public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1StatusCause: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var message: String?
        public var reason: String?

        public init(field: String? = nil, message: String? = nil, reason: String? = nil) {
            self.field = field
            self.message = message
            self.reason = reason
        }
    }
}
