public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EvictionResponder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priority: Int32

        public init(name: String, priority: Int32) {
            self.name = name
            self.priority = priority
        }
    }
}
