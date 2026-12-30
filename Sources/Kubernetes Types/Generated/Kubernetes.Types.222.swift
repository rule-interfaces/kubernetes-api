import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3ResourcePoolStatusRequest: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus?

        public init(
            metadata: Kubernetes.MetaV1ObjectMeta,
            spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
        ) {
            self.metadata = metadata
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.status = status
        }
    }
}
