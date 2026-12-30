public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1PodFailurePolicyOnPodConditionsPattern: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var status: String?

        public init(type: String, status: String? = nil) {
            self.type = type
            self.status = status
        }
    }
}
