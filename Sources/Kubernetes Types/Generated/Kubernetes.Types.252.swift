import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3WorkloadSpec: Hashable, Sendable, JSON.Coded {
        @Named("compositePodGroupTemplates")
        public var compositePodGroupTemplates: [Kubernetes.SchedulingV1alpha3CompositePodGroupTemplate]?
        @Named("controllerRef")
        public var controllerRef: Kubernetes.SchedulingV1alpha3TypedLocalObjectReference?
        @Named("podGroupTemplates")
        public var podGroupTemplates: [Kubernetes.SchedulingV1alpha3PodGroupTemplate]?

        public init(
            compositePodGroupTemplates: [Kubernetes.SchedulingV1alpha3CompositePodGroupTemplate]? = nil,
            controllerRef: Kubernetes.SchedulingV1alpha3TypedLocalObjectReference? = nil,
            podGroupTemplates: [Kubernetes.SchedulingV1alpha3PodGroupTemplate]? = nil
        ) {
            self.compositePodGroupTemplates = compositePodGroupTemplates
            self.controllerRef = controllerRef
            self.podGroupTemplates = podGroupTemplates
        }
    }
}
