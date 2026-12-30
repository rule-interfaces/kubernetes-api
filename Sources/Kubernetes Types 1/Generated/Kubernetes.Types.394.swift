import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlowcontrolV1ResourcePolicyRule: Hashable, Sendable, JSON.Coded {
        @Named("apiGroups")
        public var apiGroups: [String]
        public var resources: [String]
        public var verbs: [String]
        @Named("clusterScope")
        public var clusterScope: Bool?
        public var namespaces: [String]?

        public init(apiGroups: [String], resources: [String], verbs: [String], clusterScope: Bool? = nil, namespaces: [String]? = nil) {
            self.apiGroups = apiGroups
            self.resources = resources
            self.verbs = verbs
            self.clusterScope = clusterScope
            self.namespaces = namespaces
        }
    }
}
