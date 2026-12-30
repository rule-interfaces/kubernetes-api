import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoordinationV1Lease: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.CoordinationV1LeaseSpec?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, spec: Kubernetes.CoordinationV1LeaseSpec? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
        }
    }
}
