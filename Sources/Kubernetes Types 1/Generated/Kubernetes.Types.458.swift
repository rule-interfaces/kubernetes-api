public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1FieldSelectorRequirement: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var `operator`: String
        public var values: [String]?

        public init(key: String, operator: String, values: [String]? = nil) {
            self.key = key
            self.`operator` = `operator`
            self.values = values
        }
    }
}
