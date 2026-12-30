import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1ResourceRule: Hashable, Sendable, JSON.Coded {
        @Named("apiGroups")
        public var apiGroups: [String]?
        @Named("resourceNames")
        public var resourceNames: [String]?
        public var resources: [String]?
        public var verbs: [String]?

        public init(apiGroups: [String]? = nil, resourceNames: [String]? = nil, resources: [String]? = nil, verbs: [String]? = nil) {
            self.apiGroups = apiGroups
            self.resourceNames = resourceNames
            self.resources = resources
            self.verbs = verbs
        }
    }
}
