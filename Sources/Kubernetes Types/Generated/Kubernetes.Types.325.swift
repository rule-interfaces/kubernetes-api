import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodAntiAffinity: Hashable, Sendable, JSON.Coded {
        @Named("preferredDuringSchedulingIgnoredDuringExecution")
        public var preferredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1WeightedPodAffinityTerm]?
        @Named("requiredDuringSchedulingIgnoredDuringExecution")
        public var requiredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1PodAffinityTerm]?

        public init(
            preferredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1WeightedPodAffinityTerm]? = nil,
            requiredDuringSchedulingIgnoredDuringExecution: [Kubernetes.CoreV1PodAffinityTerm]? = nil
        ) {
            self.preferredDuringSchedulingIgnoredDuringExecution = preferredDuringSchedulingIgnoredDuringExecution
            self.requiredDuringSchedulingIgnoredDuringExecution = requiredDuringSchedulingIgnoredDuringExecution
        }
    }
}
