public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3PartitionTypeStatus: Hashable, Sendable, JSON.Coded {
        public var allocatable: Int32
        public var attribute: String
        public var total: Int32
        public var type: String

        public init(allocatable: Int32, attribute: String, total: Int32, type: String) {
            self.allocatable = allocatable
            self.attribute = attribute
            self.total = total
            self.type = type
        }
    }
}
