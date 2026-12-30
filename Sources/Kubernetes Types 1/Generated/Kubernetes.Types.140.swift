import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodExtendedResourceClaimStatus: Hashable, Sendable, JSON.Coded {
        @Named("requestMappings")
        public var requestMappings: [Kubernetes.CoreV1ContainerExtendedResourceRequest]
        @Named("resourceClaimName")
        public var resourceClaimName: String

        public init(requestMappings: [Kubernetes.CoreV1ContainerExtendedResourceRequest], resourceClaimName: String) {
            self.requestMappings = requestMappings
            self.resourceClaimName = resourceClaimName
        }
    }
}
