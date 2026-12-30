import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceDefinitionStatus: Hashable, Sendable, JSON.Coded {
        @Named("acceptedNames")
        public var acceptedNames: Kubernetes.ApiextensionsV1CustomResourceDefinitionNames?
        public var conditions: [Kubernetes.ApiextensionsV1CustomResourceDefinitionCondition]?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("storedVersions")
        public var storedVersions: [String]?

        public init(
            acceptedNames: Kubernetes.ApiextensionsV1CustomResourceDefinitionNames? = nil,
            conditions: [Kubernetes.ApiextensionsV1CustomResourceDefinitionCondition]? = nil,
            observedGeneration: Int64? = nil,
            storedVersions: [String]? = nil
        ) {
            self.acceptedNames = acceptedNames
            self.conditions = conditions
            self.observedGeneration = observedGeneration
            self.storedVersions = storedVersions
        }
    }
}
