import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1APIGroupList: Hashable, Sendable, JSON.Coded {
        public var groups: [Kubernetes.MetaV1APIGroup]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?

        public init(groups: [Kubernetes.MetaV1APIGroup], apiVersion: String? = nil, kind: String? = nil) {
            self.groups = groups
            self.apiVersion = apiVersion
            self.kind = kind
        }
    }
}
