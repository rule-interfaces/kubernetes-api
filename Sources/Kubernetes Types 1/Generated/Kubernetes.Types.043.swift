import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1ControllerRevision: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var revision: Int64?

        public init(data: JSON, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, revision: Int64? = nil) {
            self.data = data
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.revision = revision
        }
    }
}
