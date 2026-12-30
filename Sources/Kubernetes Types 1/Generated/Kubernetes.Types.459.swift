public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1Condition: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var condition: String?
        public var description: String?
        public var type: String?

        public init(id: String, condition: String? = nil, description: String? = nil, type: String? = nil) {
            self.id = id
            self.condition = condition
            self.description = description
            self.type = type
        }
    }
}
