import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceDefinitionList: Hashable, Sendable, JSON.Coded {
        public var items: [Kubernetes.ApiextensionsV1CustomResourceDefinition]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ListMeta?

        public init(items: [Kubernetes.ApiextensionsV1CustomResourceDefinition], apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ListMeta? = nil) {
            self.items = items
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}
