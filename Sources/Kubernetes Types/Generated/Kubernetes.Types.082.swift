import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceDefinitionSpec: Hashable, Sendable, JSON.Coded {
        public var group: String
        public var names: Kubernetes.ApiextensionsV1CustomResourceDefinitionNames
        public var scope: String
        public var versions: [Kubernetes.ApiextensionsV1CustomResourceDefinitionVersion]
        public var conversion: Kubernetes.ApiextensionsV1CustomResourceConversion?
        @Named("preserveUnknownFields")
        public var preserveUnknownFields: Bool?

        public init(
            group: String,
            names: Kubernetes.ApiextensionsV1CustomResourceDefinitionNames,
            scope: String,
            versions: [Kubernetes.ApiextensionsV1CustomResourceDefinitionVersion],
            conversion: Kubernetes.ApiextensionsV1CustomResourceConversion? = nil,
            preserveUnknownFields: Bool? = nil
        ) {
            self.group = group
            self.names = names
            self.scope = scope
            self.versions = versions
            self.conversion = conversion
            self.preserveUnknownFields = preserveUnknownFields
        }
    }
}
