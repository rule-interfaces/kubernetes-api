import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1AuditAnnotation: Hashable, Sendable, JSON.Coded {
        public var key: String
        @Named("valueExpression")
        public var valueExpression: String

        public init(key: String, valueExpression: String) {
            self.key = key
            self.valueExpression = valueExpression
        }
    }
}
