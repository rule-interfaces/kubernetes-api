import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1beta1WorkloadSpec: Hashable, Sendable, JSON.Coded {
        @Named("compositePodGroupTemplates")
        public var compositePodGroupTemplates: [Kubernetes.SchedulingV1beta1CompositePodGroupTemplate]?
        @Named("controllerRef")
        public var controllerRef: Kubernetes.SchedulingV1beta1TypedLocalObjectReference?
        @Named("podGroupTemplates")
        public var podGroupTemplates: [Kubernetes.SchedulingV1beta1PodGroupTemplate]?

        public init(
            compositePodGroupTemplates: [Kubernetes.SchedulingV1beta1CompositePodGroupTemplate]? = nil,
            controllerRef: Kubernetes.SchedulingV1beta1TypedLocalObjectReference? = nil,
            podGroupTemplates: [Kubernetes.SchedulingV1beta1PodGroupTemplate]? = nil
        ) {
            self.compositePodGroupTemplates = compositePodGroupTemplates
            self.controllerRef = controllerRef
            self.podGroupTemplates = podGroupTemplates
        }
    }
}
