public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeSwapStatus: Hashable, Sendable, JSON.Coded {
        public var capacity: Int64?

        public init(capacity: Int64? = nil) {
            self.capacity = capacity
        }
    }
}
