import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1WeightedPodAffinityTerm: Hashable, Sendable, JSON.Coded {
        @Named("podAffinityTerm")
        public var podAffinityTerm: Kubernetes.CoreV1PodAffinityTerm
        public var weight: Int32

        public init(podAffinityTerm: Kubernetes.CoreV1PodAffinityTerm, weight: Int32) {
            self.podAffinityTerm = podAffinityTerm
            self.weight = weight
        }
    }
}
