import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Affinity: Hashable, Sendable, JSON.Coded {
        @Named("nodeAffinity")
        public var nodeAffinity: Kubernetes.CoreV1NodeAffinity?
        @Named("podAffinity")
        public var podAffinity: Kubernetes.CoreV1PodAffinity?
        @Named("podAntiAffinity")
        public var podAntiAffinity: Kubernetes.CoreV1PodAntiAffinity?

        public init(nodeAffinity: Kubernetes.CoreV1NodeAffinity? = nil, podAffinity: Kubernetes.CoreV1PodAffinity? = nil, podAntiAffinity: Kubernetes.CoreV1PodAntiAffinity? = nil) {
            self.nodeAffinity = nodeAffinity
            self.podAffinity = podAffinity
            self.podAntiAffinity = podAntiAffinity
        }
    }
}
