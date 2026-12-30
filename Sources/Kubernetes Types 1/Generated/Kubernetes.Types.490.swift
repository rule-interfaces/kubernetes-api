import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceFieldSelector: Hashable, Sendable, JSON.Coded {
        public var resource: String
        @Named("containerName")
        public var containerName: String?
        public var divisor: String?

        public init(resource: String, containerName: String? = nil, divisor: String? = nil) {
            self.resource = resource
            self.containerName = containerName
            self.divisor = divisor
        }
    }
}
