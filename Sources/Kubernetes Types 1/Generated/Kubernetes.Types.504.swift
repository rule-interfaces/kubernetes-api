import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1ValidationRule: Hashable, Sendable, JSON.Coded {
        public var rule: String
        @Named("fieldPath")
        public var fieldPath: String?
        public var message: String?
        @Named("messageExpression")
        public var messageExpression: String?
        @Named("optionalOldSelf")
        public var optionalOldSelf: Bool?
        public var reason: String?

        public init(rule: String, fieldPath: String? = nil, message: String? = nil, messageExpression: String? = nil, optionalOldSelf: Bool? = nil, reason: String? = nil) {
            self.rule = rule
            self.fieldPath = fieldPath
            self.message = message
            self.messageExpression = messageExpression
            self.optionalOldSelf = optionalOldSelf
            self.reason = reason
        }
    }
}
