public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1NonResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var verb: String?

        public init(path: String? = nil, verb: String? = nil) {
            self.path = path
            self.verb = verb
        }
    }
}
