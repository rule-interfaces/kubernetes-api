import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1beta1PodGroupTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("schedulingPolicy")
        public var schedulingPolicy: Kubernetes.SchedulingV1beta1PodGroupSchedulingPolicy
        @Named("disruptionMode")
        public var disruptionMode: Kubernetes.SchedulingV1beta1DisruptionMode?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var priority: Int32?
        @Named("priorityClassName")
        public var priorityClassName: String?
        @Named("resourceClaims")
        public var resourceClaims: [Kubernetes.SchedulingV1beta1PodGroupResourceClaim]?
        @Named("schedulingConstraints")
        public var schedulingConstraints: Kubernetes.SchedulingV1beta1PodGroupSchedulingConstraints?

        public init(
            name: String,
            schedulingPolicy: Kubernetes.SchedulingV1beta1PodGroupSchedulingPolicy,
            disruptionMode: Kubernetes.SchedulingV1beta1DisruptionMode? = nil,
            preemptionPolicy: String? = nil,
            priority: Int32? = nil,
            priorityClassName: String? = nil,
            resourceClaims: [Kubernetes.SchedulingV1beta1PodGroupResourceClaim]? = nil,
            schedulingConstraints: Kubernetes.SchedulingV1beta1PodGroupSchedulingConstraints? = nil
        ) {
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.disruptionMode = disruptionMode
            self.preemptionPolicy = preemptionPolicy
            self.priority = priority
            self.priorityClassName = priorityClassName
            self.resourceClaims = resourceClaims
            self.schedulingConstraints = schedulingConstraints
        }
    }
}
