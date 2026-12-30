import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1JSONSchemaProps: Hashable, Sendable, JSON.Coded {
        @Named("$ref")
        public var ref: String?
        @Named("$schema")
        public var schema: String?
        @Named("additionalItems")
        public var additionalItems: JSON?
        @Named("additionalProperties")
        public var additionalProperties: JSON?
        @Named("allOf")
        public var allOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]?
        @Named("anyOf")
        public var anyOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]?
        public var `default`: JSON?
        public var definitions: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]?
        public var dependencies: [String: JSON]?
        public var description: String?
        public var `enum`: [JSON]?
        public var example: JSON?
        @Named("exclusiveMaximum")
        public var exclusiveMaximum: Bool?
        @Named("exclusiveMinimum")
        public var exclusiveMinimum: Bool?
        @Named("externalDocs")
        public var externalDocs: Kubernetes.ApiextensionsV1ExternalDocumentation?
        public var format: String?
        public var id: String?
        public var items: JSON?
        @Named("maxItems")
        public var maxItems: Int64?
        @Named("maxLength")
        public var maxLength: Int64?
        @Named("maxProperties")
        public var maxProperties: Int64?
        public var maximum: Double?
        @Named("minItems")
        public var minItems: Int64?
        @Named("minLength")
        public var minLength: Int64?
        @Named("minProperties")
        public var minProperties: Int64?
        public var minimum: Double?
        @Named("multipleOf")
        public var multipleOf: Double?
        public var not: Kubernetes.Indirect<Kubernetes.ApiextensionsV1JSONSchemaProps>?
        public var nullable: Bool?
        @Named("oneOf")
        public var oneOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]?
        public var pattern: String?
        @Named("patternProperties")
        public var patternProperties: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]?
        public var properties: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]?
        public var required: [String]?
        public var title: String?
        public var type: String?
        @Named("uniqueItems")
        public var uniqueItems: Bool?
        @Named("x-kubernetes-embedded-resource")
        public var xKubernetesEmbeddedResource: Bool?
        @Named("x-kubernetes-int-or-string")
        public var xKubernetesIntOrString: Bool?
        @Named("x-kubernetes-list-map-keys")
        public var xKubernetesListMapKeys: [String]?
        @Named("x-kubernetes-list-type")
        public var xKubernetesListType: String?
        @Named("x-kubernetes-map-type")
        public var xKubernetesMapType: String?
        @Named("x-kubernetes-preserve-unknown-fields")
        public var xKubernetesPreserveUnknownFields: Bool?
        @Named("x-kubernetes-validations")
        public var xKubernetesValidations: [Kubernetes.ApiextensionsV1ValidationRule]?

        public init(
            ref: String? = nil,
            schema: String? = nil,
            additionalItems: JSON? = nil,
            additionalProperties: JSON? = nil,
            allOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            anyOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            default: JSON? = nil,
            definitions: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            dependencies: [String: JSON]? = nil,
            description: String? = nil,
            enum: [JSON]? = nil,
            example: JSON? = nil,
            exclusiveMaximum: Bool? = nil,
            exclusiveMinimum: Bool? = nil,
            externalDocs: Kubernetes.ApiextensionsV1ExternalDocumentation? = nil,
            format: String? = nil,
            id: String? = nil,
            items: JSON? = nil,
            maxItems: Int64? = nil,
            maxLength: Int64? = nil,
            maxProperties: Int64? = nil,
            maximum: Double? = nil,
            minItems: Int64? = nil,
            minLength: Int64? = nil,
            minProperties: Int64? = nil,
            minimum: Double? = nil,
            multipleOf: Double? = nil,
            not: Kubernetes.Indirect<Kubernetes.ApiextensionsV1JSONSchemaProps>? = nil,
            nullable: Bool? = nil,
            oneOf: [Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            pattern: String? = nil,
            patternProperties: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            properties: [String: Kubernetes.ApiextensionsV1JSONSchemaProps]? = nil,
            required: [String]? = nil,
            title: String? = nil,
            type: String? = nil,
            uniqueItems: Bool? = nil,
            xKubernetesEmbeddedResource: Bool? = nil,
            xKubernetesIntOrString: Bool? = nil,
            xKubernetesListMapKeys: [String]? = nil,
            xKubernetesListType: String? = nil,
            xKubernetesMapType: String? = nil,
            xKubernetesPreserveUnknownFields: Bool? = nil,
            xKubernetesValidations: [Kubernetes.ApiextensionsV1ValidationRule]? = nil
        ) {
            self.ref = ref
            self.schema = schema
            self.additionalItems = additionalItems
            self.additionalProperties = additionalProperties
            self.allOf = allOf
            self.anyOf = anyOf
            self.`default` = `default`
            self.definitions = definitions
            self.dependencies = dependencies
            self.description = description
            self.`enum` = `enum`
            self.example = example
            self.exclusiveMaximum = exclusiveMaximum
            self.exclusiveMinimum = exclusiveMinimum
            self.externalDocs = externalDocs
            self.format = format
            self.id = id
            self.items = items
            self.maxItems = maxItems
            self.maxLength = maxLength
            self.maxProperties = maxProperties
            self.maximum = maximum
            self.minItems = minItems
            self.minLength = minLength
            self.minProperties = minProperties
            self.minimum = minimum
            self.multipleOf = multipleOf
            self.not = not
            self.nullable = nullable
            self.oneOf = oneOf
            self.pattern = pattern
            self.patternProperties = patternProperties
            self.properties = properties
            self.required = required
            self.title = title
            self.type = type
            self.uniqueItems = uniqueItems
            self.xKubernetesEmbeddedResource = xKubernetesEmbeddedResource
            self.xKubernetesIntOrString = xKubernetesIntOrString
            self.xKubernetesListMapKeys = xKubernetesListMapKeys
            self.xKubernetesListType = xKubernetesListType
            self.xKubernetesMapType = xKubernetesMapType
            self.xKubernetesPreserveUnknownFields = xKubernetesPreserveUnknownFields
            self.xKubernetesValidations = xKubernetesValidations
        }
    }
}
