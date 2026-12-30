import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceDefinitionVersion: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var served: Bool
        public var storage: Bool
        @Named("additionalPrinterColumns")
        public var additionalPrinterColumns: [Kubernetes.ApiextensionsV1CustomResourceColumnDefinition]?
        public var deprecated: Bool?
        @Named("deprecationWarning")
        public var deprecationWarning: String?
        public var schema: Kubernetes.ApiextensionsV1CustomResourceValidation?
        @Named("selectableFields")
        public var selectableFields: [Kubernetes.ApiextensionsV1SelectableField]?
        public var subresources: Kubernetes.ApiextensionsV1CustomResourceSubresources?

        @inline(never)
        public init(
            name: String,
            served: Bool,
            storage: Bool,
            additionalPrinterColumns: [Kubernetes.ApiextensionsV1CustomResourceColumnDefinition]? = nil,
            deprecated: Bool? = nil,
            deprecationWarning: String? = nil,
            schema: Kubernetes.ApiextensionsV1CustomResourceValidation? = nil,
            selectableFields: [Kubernetes.ApiextensionsV1SelectableField]? = nil,
            subresources: Kubernetes.ApiextensionsV1CustomResourceSubresources? = nil
        ) {
            self.name = name
            self.served = served
            self.storage = storage
            self.additionalPrinterColumns = additionalPrinterColumns
            self.deprecated = deprecated
            self.deprecationWarning = deprecationWarning
            self.schema = schema
            self.selectableFields = selectableFields
            self.subresources = subresources
        }
    }
}
