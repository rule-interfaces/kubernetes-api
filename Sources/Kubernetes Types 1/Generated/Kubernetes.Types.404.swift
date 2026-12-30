public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1CELDeviceSelector: Hashable, Sendable, JSON.Coded {
        public var expression: String

        public init(expression: String) {
            self.expression = expression
        }
    }
}
