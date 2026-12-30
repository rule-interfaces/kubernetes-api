public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMapEnvSource: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var optional: Bool?

        public init(name: String? = nil, optional: Bool? = nil) {
            self.name = name
            self.optional = optional
        }
    }
}
