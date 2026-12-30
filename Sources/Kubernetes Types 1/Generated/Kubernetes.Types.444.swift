public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1KeyToPath: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var path: String
        public var mode: Int32?
        public var user: Int64?

        public init(key: String, path: String, mode: Int32? = nil, user: Int64? = nil) {
            self.key = key
            self.path = path
            self.mode = mode
            self.user = user
        }
    }
}
