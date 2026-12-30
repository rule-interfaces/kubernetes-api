public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1TargetResponder: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var priority: Int32
        public var state: String

        public init(name: String, priority: Int32, state: String) {
            self.name = name
            self.priority = priority
            self.state = state
        }
    }
}
