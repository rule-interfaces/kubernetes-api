public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1beta1MatchCondition: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String

        public init(expression: String, name: String) {
            self.expression = expression
            self.name = name
        }
    }
}
