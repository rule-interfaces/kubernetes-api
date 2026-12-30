import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1Job: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.BatchV1JobSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.BatchV1JobStatus?

        @inline(never)
        public init(spec: Kubernetes.BatchV1JobSpec, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, status: Kubernetes.BatchV1JobStatus? = nil) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
