import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3PodGroupSpec: Hashable, Sendable, JSON.Coded {
        @Named("schedulingPolicy")
        public var schedulingPolicy: Kubernetes.SchedulingV1alpha3PodGroupSchedulingPolicy
        @Named("disruptionMode")
        public var disruptionMode: Kubernetes.SchedulingV1alpha3DisruptionMode?
        @Named("parentCompositePodGroupName")
        public var parentCompositePodGroupName: String?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var priority: Int32?
        @Named("priorityClassName")
        public var priorityClassName: String?
        @Named("resourceClaims")
        public var resourceClaims: [Kubernetes.SchedulingV1alpha3PodGroupResourceClaim]?
        @Named("schedulingConstraints")
        public var schedulingConstraints: Kubernetes.SchedulingV1alpha3PodGroupSchedulingConstraints?
        @Named("workloadRef")
        public var workloadRef: Kubernetes.SchedulingV1alpha3WorkloadReference?

        public init(
            schedulingPolicy: Kubernetes.SchedulingV1alpha3PodGroupSchedulingPolicy,
            disruptionMode: Kubernetes.SchedulingV1alpha3DisruptionMode? = nil,
            parentCompositePodGroupName: String? = nil,
            preemptionPolicy: String? = nil,
            priority: Int32? = nil,
            priorityClassName: String? = nil,
            resourceClaims: [Kubernetes.SchedulingV1alpha3PodGroupResourceClaim]? = nil,
            schedulingConstraints: Kubernetes.SchedulingV1alpha3PodGroupSchedulingConstraints? = nil,
            workloadRef: Kubernetes.SchedulingV1alpha3WorkloadReference? = nil
        ) {
            self.schedulingPolicy = schedulingPolicy
            self.disruptionMode = disruptionMode
            self.parentCompositePodGroupName = parentCompositePodGroupName
            self.preemptionPolicy = preemptionPolicy
            self.priority = priority
            self.priorityClassName = priorityClassName
            self.resourceClaims = resourceClaims
            self.schedulingConstraints = schedulingConstraints
            self.workloadRef = workloadRef
        }
    }
}
