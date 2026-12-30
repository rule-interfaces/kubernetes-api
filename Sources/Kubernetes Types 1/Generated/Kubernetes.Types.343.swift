public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceStatus: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var resources: [Kubernetes.CoreV1ResourceHealth]?

        public init(name: String, resources: [Kubernetes.CoreV1ResourceHealth]? = nil) {
            self.name = name
            self.resources = resources
        }
    }
}
