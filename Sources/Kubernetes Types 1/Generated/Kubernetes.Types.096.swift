import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RbacV1PolicyRule: Hashable, Sendable, JSON.Coded {
        public var verbs: [String]
        @Named("apiGroups")
        public var apiGroups: [String]?
        @Named("nonResourceURLs")
        public var nonResourceUrls: [String]?
        @Named("resourceNames")
        public var resourceNames: [String]?
        public var resources: [String]?

        public init(verbs: [String], apiGroups: [String]? = nil, nonResourceUrls: [String]? = nil, resourceNames: [String]? = nil, resources: [String]? = nil) {
            self.verbs = verbs
            self.apiGroups = apiGroups
            self.nonResourceUrls = nonResourceUrls
            self.resourceNames = resourceNames
            self.resources = resources
        }
    }
}
