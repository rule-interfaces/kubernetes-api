public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1SuccessPolicy: Hashable, Sendable, JSON.Coded {
        public var rules: [Kubernetes.BatchV1SuccessPolicyRule]

        public init(rules: [Kubernetes.BatchV1SuccessPolicyRule]) {
            self.rules = rules
        }
    }
}
