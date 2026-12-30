import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1WorkloadPodGroupResourceClaim: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("resourceClaimName")
        public var resourceClaimName: String?
        @Named("resourceClaimTemplateName")
        public var resourceClaimTemplateName: String?

        public init(name: String, resourceClaimName: String? = nil, resourceClaimTemplateName: String? = nil) {
            self.name = name
            self.resourceClaimName = resourceClaimName
            self.resourceClaimTemplateName = resourceClaimTemplateName
        }
    }
}
