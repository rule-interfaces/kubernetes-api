public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationV1UserInfo: Hashable, Sendable, JSON.Coded {
        public var extra: [String: [String]]?
        public var groups: [String]?
        public var uid: String?
        public var username: String?

        public init(extra: [String: [String]]? = nil, groups: [String]? = nil, uid: String? = nil, username: String? = nil) {
            self.extra = extra
            self.groups = groups
            self.uid = uid
            self.username = username
        }
    }
}
