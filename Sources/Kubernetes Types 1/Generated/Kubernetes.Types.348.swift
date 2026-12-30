import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ScopedResourceSelectorRequirement: Hashable, Sendable, JSON.Coded {
        public var `operator`: String
        @Named("scopeName")
        public var scopeName: String
        public var values: [String]?

        public init(operator: String, scopeName: String, values: [String]? = nil) {
            self.`operator` = `operator`
            self.scopeName = scopeName
            self.values = values
        }
    }
}
