import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ExtraNodeAllocatableResource: Hashable, Sendable, JSON.Coded {
        @Named("containerName")
        public var containerName: String
        public var limits: [String: String]
        public var requests: [String: String]?

        public init(containerName: String, limits: [String: String], requests: [String: String]? = nil) {
            self.containerName = containerName
            self.limits = limits
            self.requests = requests
        }
    }
}
