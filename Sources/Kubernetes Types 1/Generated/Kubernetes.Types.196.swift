import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1RuleWithOperations: Hashable, Sendable, JSON.Coded {
        @Named("apiGroups")
        public var apiGroups: [String]?
        @Named("apiVersions")
        public var apiVersions: [String]?
        public var operations: [String]?
        public var resources: [String]?
        public var scope: String?

        public init(apiGroups: [String]? = nil, apiVersions: [String]? = nil, operations: [String]? = nil, resources: [String]? = nil, scope: String? = nil) {
            self.apiGroups = apiGroups
            self.apiVersions = apiVersions
            self.operations = operations
            self.resources = resources
            self.scope = scope
        }
    }
}
