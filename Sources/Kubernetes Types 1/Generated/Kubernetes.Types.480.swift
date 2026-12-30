public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3ShareableCapacityStatus: Hashable, Sendable, JSON.Coded {
        public var available: String
        public var consumed: String
        public var name: String
        public var total: String

        public init(available: String, consumed: String, name: String, total: String) {
            self.available = available
            self.consumed = consumed
            self.name = name
            self.total = total
        }
    }
}
