public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ComponentCondition: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        public var error: String?
        public var message: String?

        public init(status: String, type: String, error: String? = nil, message: String? = nil) {
            self.status = status
            self.type = type
            self.error = error
            self.message = message
        }
    }
}
