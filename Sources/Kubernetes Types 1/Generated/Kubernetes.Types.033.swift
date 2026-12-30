import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1APIResourceList: Hashable, Sendable, JSON.Coded {
        @Named("groupVersion")
        public var groupVersion: String
        public var resources: [Kubernetes.MetaV1APIResource]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?

        public init(groupVersion: String, resources: [Kubernetes.MetaV1APIResource], apiVersion: String? = nil, kind: String? = nil) {
            self.groupVersion = groupVersion
            self.resources = resources
            self.apiVersion = apiVersion
            self.kind = kind
        }
    }
}
