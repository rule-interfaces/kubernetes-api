public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMapKeySelector: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String?
        public var optional: Bool?

        public init(key: String, name: String? = nil, optional: Bool? = nil) {
            self.key = key
            self.name = name
            self.optional = optional
        }
    }
}
