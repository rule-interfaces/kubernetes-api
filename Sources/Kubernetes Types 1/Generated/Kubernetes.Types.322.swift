public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SELinuxOptions: Hashable, Sendable, JSON.Coded {
        public var level: String?
        public var role: String?
        public var type: String?
        public var user: String?

        public init(level: String? = nil, role: String? = nil, type: String? = nil, user: String? = nil) {
            self.level = level
            self.role = role
            self.type = type
            self.user = user
        }
    }
}
