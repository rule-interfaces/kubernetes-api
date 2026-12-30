public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceDerivedAttribute: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var name: String

        public init(expression: String, name: String) {
            self.expression = expression
            self.name = name
        }
    }
}
