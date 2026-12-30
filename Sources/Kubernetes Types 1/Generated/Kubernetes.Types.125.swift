import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1TypedObjectReference: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String
        @Named("apiGroup")
        public var apiGroup: String?
        public var namespace: String?

        public init(kind: String, name: String, apiGroup: String? = nil, namespace: String? = nil) {
            self.kind = kind
            self.name = name
            self.apiGroup = apiGroup
            self.namespace = namespace
        }
    }
}
