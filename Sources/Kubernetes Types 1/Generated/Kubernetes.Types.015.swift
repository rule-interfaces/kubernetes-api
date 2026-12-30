import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Binding: Hashable, Sendable, JSON.Coded {
        public var target: Kubernetes.CoreV1ObjectReference
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(target: Kubernetes.CoreV1ObjectReference, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.target = target
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}
