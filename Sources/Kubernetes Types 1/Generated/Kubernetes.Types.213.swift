import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceDefinitionNames: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var plural: String
        public var categories: [String]?
        @Named("listKind")
        public var listKind: String?
        @Named("shortNames")
        public var shortNames: [String]?
        public var singular: String?

        public init(kind: String, plural: String, categories: [String]? = nil, listKind: String? = nil, shortNames: [String]? = nil, singular: String? = nil) {
            self.kind = kind
            self.plural = plural
            self.categories = categories
            self.listKind = listKind
            self.shortNames = shortNames
            self.singular = singular
        }
    }
}
