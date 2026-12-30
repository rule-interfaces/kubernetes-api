import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3PodGroupStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("resourceClaimStatuses")
        public var resourceClaimStatuses: [Kubernetes.SchedulingV1alpha3PodGroupResourceClaimStatus]?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil, resourceClaimStatuses: [Kubernetes.SchedulingV1alpha3PodGroupResourceClaimStatus]? = nil) {
            self.conditions = conditions
            self.resourceClaimStatuses = resourceClaimStatuses
        }
    }
}
