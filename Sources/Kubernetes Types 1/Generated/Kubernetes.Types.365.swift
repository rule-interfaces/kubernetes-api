public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1beta1ApplyConfiguration: Hashable, Sendable, JSON.Coded {
        public var expression: String?

        public init(expression: String? = nil) {
            self.expression = expression
        }
    }
}
