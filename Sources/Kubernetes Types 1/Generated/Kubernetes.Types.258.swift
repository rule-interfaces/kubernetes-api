public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1ParentReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var resource: String
        public var group: String?
        public var namespace: String?

        public init(name: String, resource: String, group: String? = nil, namespace: String? = nil) {
            self.name = name
            self.resource = resource
            self.group = group
            self.namespace = namespace
        }
    }
}
