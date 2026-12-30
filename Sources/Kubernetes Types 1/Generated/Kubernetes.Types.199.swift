import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1TypeChecking: Hashable, Sendable, JSON.Coded {
        @Named("expressionWarnings")
        public var expressionWarnings: [Kubernetes.AdmissionregistrationV1ExpressionWarning]?

        public init(expressionWarnings: [Kubernetes.AdmissionregistrationV1ExpressionWarning]? = nil) {
            self.expressionWarnings = expressionWarnings
        }
    }
}
