import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceValidation: Hashable, Sendable, JSON.Coded {
        @Named("openAPIV3Schema")
        public var openApiv3Schema: Kubernetes.ApiextensionsV1JSONSchemaProps?

        public init(openApiv3Schema: Kubernetes.ApiextensionsV1JSONSchemaProps? = nil) {
            self.openApiv3Schema = openApiv3Schema
        }
    }
}
