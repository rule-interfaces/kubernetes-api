import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1Validation: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var message: String?
        @Named("messageExpression")
        public var messageExpression: String?
        public var reason: String?

        public init(expression: String, message: String? = nil, messageExpression: String? = nil, reason: String? = nil) {
            self.expression = expression
            self.message = message
            self.messageExpression = messageExpression
            self.reason = reason
        }
    }
}
