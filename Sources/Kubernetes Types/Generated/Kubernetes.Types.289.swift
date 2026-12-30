import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1Status: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var code: Int32?
        public var details: Kubernetes.MetaV1StatusDetails?
        public var kind: String?
        public var message: String?
        public var metadata: Kubernetes.MetaV1ListMeta?
        public var reason: String?
        public var status: String?

        public init(
            apiVersion: String? = nil,
            code: Int32? = nil,
            details: Kubernetes.MetaV1StatusDetails? = nil,
            kind: String? = nil,
            message: String? = nil,
            metadata: Kubernetes.MetaV1ListMeta? = nil,
            reason: String? = nil,
            status: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.code = code
            self.details = details
            self.kind = kind
            self.message = message
            self.metadata = metadata
            self.reason = reason
            self.status = status
        }
    }
}
