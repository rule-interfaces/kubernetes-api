import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceColumnDefinition: Hashable, Sendable, JSON.Coded {
        @Named("jsonPath")
        public var jsonPath: String
        public var name: String
        public var type: String
        public var description: String?
        public var format: String?
        public var priority: Int32?

        public init(jsonPath: String, name: String, type: String, description: String? = nil, format: String? = nil, priority: Int32? = nil) {
            self.jsonPath = jsonPath
            self.name = name
            self.type = type
            self.description = description
            self.format = format
            self.priority = priority
        }
    }
}
