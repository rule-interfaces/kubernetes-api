public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1ExternalDocumentation: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var url: String?

        public init(description: String? = nil, url: String? = nil) {
            self.description = description
            self.url = url
        }
    }
}
