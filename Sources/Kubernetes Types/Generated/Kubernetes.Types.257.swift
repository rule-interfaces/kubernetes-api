import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1beta1CompositePodGroupSpec: Hashable, Sendable, JSON.Coded {
        @Named("schedulingPolicy")
        public var schedulingPolicy: Kubernetes.SchedulingV1beta1CompositePodGroupSchedulingPolicy
        @Named("workloadRef")
        public var workloadRef: Kubernetes.SchedulingV1beta1WorkloadReference
        @Named("disruptionMode")
        public var disruptionMode: Kubernetes.SchedulingV1beta1CompositeDisruptionMode?
        @Named("parentCompositePodGroupName")
        public var parentCompositePodGroupName: String?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var priority: Int32?
        @Named("priorityClassName")
        public var priorityClassName: String?
        @Named("schedulingConstraints")
        public var schedulingConstraints: Kubernetes.SchedulingV1beta1CompositePodGroupSchedulingConstraints?

        public init(
            schedulingPolicy: Kubernetes.SchedulingV1beta1CompositePodGroupSchedulingPolicy,
            workloadRef: Kubernetes.SchedulingV1beta1WorkloadReference,
            disruptionMode: Kubernetes.SchedulingV1beta1CompositeDisruptionMode? = nil,
            parentCompositePodGroupName: String? = nil,
            preemptionPolicy: String? = nil,
            priority: Int32? = nil,
            priorityClassName: String? = nil,
            schedulingConstraints: Kubernetes.SchedulingV1beta1CompositePodGroupSchedulingConstraints? = nil
        ) {
            self.schedulingPolicy = schedulingPolicy
            self.workloadRef = workloadRef
            self.disruptionMode = disruptionMode
            self.parentCompositePodGroupName = parentCompositePodGroupName
            self.preemptionPolicy = preemptionPolicy
            self.priority = priority
            self.priorityClassName = priorityClassName
            self.schedulingConstraints = schedulingConstraints
        }
    }
}
