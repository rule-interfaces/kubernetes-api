import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DeploymentSchedulingConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("disruptionMode")
        public var disruptionMode: Kubernetes.SchedulingV1WorkloadPodGroupDisruptionMode?
        @Named("resourceClaims")
        public var resourceClaims: [Kubernetes.SchedulingV1WorkloadPodGroupResourceClaim]?
        @Named("schedulingConstraints")
        public var schedulingConstraints: Kubernetes.SchedulingV1WorkloadPodGroupSchedulingConstraints?
        @Named("schedulingPolicy")
        public var schedulingPolicy: Kubernetes.SchedulingV1WorkloadPodGroupSchedulingPolicy?

        public init(
            disruptionMode: Kubernetes.SchedulingV1WorkloadPodGroupDisruptionMode? = nil,
            resourceClaims: [Kubernetes.SchedulingV1WorkloadPodGroupResourceClaim]? = nil,
            schedulingConstraints: Kubernetes.SchedulingV1WorkloadPodGroupSchedulingConstraints? = nil,
            schedulingPolicy: Kubernetes.SchedulingV1WorkloadPodGroupSchedulingPolicy? = nil
        ) {
            self.disruptionMode = disruptionMode
            self.resourceClaims = resourceClaims
            self.schedulingConstraints = schedulingConstraints
            self.schedulingPolicy = schedulingPolicy
        }
    }
}
