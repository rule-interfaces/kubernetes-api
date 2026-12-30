import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3CompositePodGroupTemplate: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("schedulingPolicy")
        public var schedulingPolicy: Kubernetes.SchedulingV1alpha3CompositePodGroupSchedulingPolicy
        @Named("compositePodGroupTemplates")
        public var compositePodGroupTemplates: [Kubernetes.SchedulingV1alpha3CompositePodGroupTemplate]?
        @Named("disruptionMode")
        public var disruptionMode: Kubernetes.SchedulingV1alpha3CompositeDisruptionMode?
        @Named("podGroupTemplates")
        public var podGroupTemplates: [Kubernetes.SchedulingV1alpha3PodGroupTemplate]?
        @Named("preemptionPolicy")
        public var preemptionPolicy: String?
        public var priority: Int32?
        @Named("priorityClassName")
        public var priorityClassName: String?
        @Named("schedulingConstraints")
        public var schedulingConstraints: Kubernetes.SchedulingV1alpha3CompositePodGroupSchedulingConstraints?

        public init(
            name: String,
            schedulingPolicy: Kubernetes.SchedulingV1alpha3CompositePodGroupSchedulingPolicy,
            compositePodGroupTemplates: [Kubernetes.SchedulingV1alpha3CompositePodGroupTemplate]? = nil,
            disruptionMode: Kubernetes.SchedulingV1alpha3CompositeDisruptionMode? = nil,
            podGroupTemplates: [Kubernetes.SchedulingV1alpha3PodGroupTemplate]? = nil,
            preemptionPolicy: String? = nil,
            priority: Int32? = nil,
            priorityClassName: String? = nil,
            schedulingConstraints: Kubernetes.SchedulingV1alpha3CompositePodGroupSchedulingConstraints? = nil
        ) {
            self.name = name
            self.schedulingPolicy = schedulingPolicy
            self.compositePodGroupTemplates = compositePodGroupTemplates
            self.disruptionMode = disruptionMode
            self.podGroupTemplates = podGroupTemplates
            self.preemptionPolicy = preemptionPolicy
            self.priority = priority
            self.priorityClassName = priorityClassName
            self.schedulingConstraints = schedulingConstraints
        }
    }
}
