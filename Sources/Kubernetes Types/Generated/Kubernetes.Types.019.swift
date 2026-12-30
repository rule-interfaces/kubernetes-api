public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodTemplateSpec: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.CoreV1PodSpec?

        @inline(never)
        public init(metadata: Kubernetes.MetaV1ObjectMeta? = nil, spec: Kubernetes.CoreV1PodSpec? = nil) {
            self.metadata = metadata
            self.spec = spec
        }
    }
}
