import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Endpoints: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var subsets: [Kubernetes.CoreV1EndpointSubset]?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, subsets: [Kubernetes.CoreV1EndpointSubset]? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.subsets = subsets
        }
    }
}
