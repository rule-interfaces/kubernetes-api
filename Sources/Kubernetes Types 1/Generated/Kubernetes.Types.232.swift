import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1NonResourceRule: Hashable, Sendable, JSON.Coded {
        @Named("nonResourceURLs")
        public var nonResourceUrls: [String]?
        public var verbs: [String]?

        public init(nonResourceUrls: [String]? = nil, verbs: [String]? = nil) {
            self.nonResourceUrls = nonResourceUrls
            self.verbs = verbs
        }
    }
}
