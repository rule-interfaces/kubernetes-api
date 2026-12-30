import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerResizePolicy: Hashable, Sendable, JSON.Coded {
        @Named("resourceName")
        public var resourceName: String
        @Named("restartPolicy")
        public var restartPolicy: String

        public init(resourceName: String, restartPolicy: String) {
            self.resourceName = resourceName
            self.restartPolicy = restartPolicy
        }
    }
}
