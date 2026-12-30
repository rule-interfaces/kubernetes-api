public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1JobTemplateSpec: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.BatchV1JobSpec
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        @inline(never)
        public init(spec: Kubernetes.BatchV1JobSpec, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.spec = spec
            self.metadata = metadata
        }
    }
}
