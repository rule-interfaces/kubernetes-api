public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1Requester: Hashable, Sendable, JSON.Coded {
        public var intent: String
        public var name: String

        public init(intent: String, name: String) {
            self.intent = intent
            self.name = name
        }
    }
}
