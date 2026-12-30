public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1GroupResource: Hashable, Sendable, JSON.Coded {
        public var group: String
        public var resource: String

        public init(group: String, resource: String) {
            self.group = group
            self.resource = resource
        }
    }
}
