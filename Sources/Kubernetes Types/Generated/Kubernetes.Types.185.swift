import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodeV1RuntimeClass: Hashable, Sendable, JSON.Coded {
        public var handler: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var overhead: Kubernetes.NodeV1Overhead?
        public var scheduling: Kubernetes.NodeV1Scheduling?

        public init(
            handler: String,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            overhead: Kubernetes.NodeV1Overhead? = nil,
            scheduling: Kubernetes.NodeV1Scheduling? = nil
        ) {
            self.handler = handler
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.overhead = overhead
            self.scheduling = scheduling
        }
    }
}
