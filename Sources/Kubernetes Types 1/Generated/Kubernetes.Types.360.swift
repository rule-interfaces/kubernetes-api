import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1ExpressionWarning: Hashable, Sendable, JSON.Coded {
        @Named("fieldRef")
        public var fieldRef: String
        public var warning: String

        public init(fieldRef: String, warning: String) {
            self.fieldRef = fieldRef
            self.warning = warning
        }
    }
}
