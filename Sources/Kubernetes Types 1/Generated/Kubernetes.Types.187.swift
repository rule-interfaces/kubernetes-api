import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1APIResource: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String
        public var namespaced: Bool
        @Named("singularName")
        public var singularName: String
        public var verbs: [String]
        public var categories: [String]?
        public var group: String?
        @Named("shortNames")
        public var shortNames: [String]?
        @Named("storageVersionHash")
        public var storageVersionHash: String?
        public var version: String?

        public init(
            kind: String,
            name: String,
            namespaced: Bool,
            singularName: String,
            verbs: [String],
            categories: [String]? = nil,
            group: String? = nil,
            shortNames: [String]? = nil,
            storageVersionHash: String? = nil,
            version: String? = nil
        ) {
            self.kind = kind
            self.name = name
            self.namespaced = namespaced
            self.singularName = singularName
            self.verbs = verbs
            self.categories = categories
            self.group = group
            self.shortNames = shortNames
            self.storageVersionHash = storageVersionHash
            self.version = version
        }
    }
}
