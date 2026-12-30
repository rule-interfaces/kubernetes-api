import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressClassParametersReference: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String
        @Named("apiGroup")
        public var apiGroup: String?
        public var namespace: String?
        public var scope: String?

        public init(kind: String, name: String, apiGroup: String? = nil, namespace: String? = nil, scope: String? = nil) {
            self.kind = kind
            self.name = name
            self.apiGroup = apiGroup
            self.namespace = namespace
            self.scope = scope
        }
    }
}
