import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1NamedRuleWithOperations: Hashable, Sendable, JSON.Coded {
        @Named("apiGroups")
        public var apiGroups: [String]?
        @Named("apiVersions")
        public var apiVersions: [String]?
        public var operations: [String]?
        @Named("resourceNames")
        public var resourceNames: [String]?
        public var resources: [String]?
        public var scope: String?

        public init(apiGroups: [String]? = nil, apiVersions: [String]? = nil, operations: [String]? = nil, resourceNames: [String]? = nil, resources: [String]? = nil, scope: String? = nil) {
            self.apiGroups = apiGroups
            self.apiVersions = apiVersions
            self.operations = operations
            self.resourceNames = resourceNames
            self.resources = resources
            self.scope = scope
        }
    }
}
