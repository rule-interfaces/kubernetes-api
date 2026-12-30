import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerExtendedResourceRequest: Hashable, Sendable, JSON.Coded {
        @Named("containerName")
        public var containerName: String
        @Named("requestName")
        public var requestName: String
        @Named("resourceName")
        public var resourceName: String

        public init(containerName: String, requestName: String, resourceName: String) {
            self.containerName = containerName
            self.requestName = requestName
            self.resourceName = resourceName
        }
    }
}
