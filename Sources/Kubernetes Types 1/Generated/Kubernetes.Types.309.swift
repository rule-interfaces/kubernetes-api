import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1StatusDetails: Hashable, Sendable, JSON.Coded {
        public var causes: [Kubernetes.MetaV1StatusCause]?
        public var group: String?
        public var kind: String?
        public var name: String?
        @Named("retryAfterSeconds")
        public var retryAfterSeconds: Int32?
        public var uid: String?

        public init(causes: [Kubernetes.MetaV1StatusCause]? = nil, group: String? = nil, kind: String? = nil, name: String? = nil, retryAfterSeconds: Int32? = nil, uid: String? = nil) {
            self.causes = causes
            self.group = group
            self.kind = kind
            self.name = name
            self.retryAfterSeconds = retryAfterSeconds
            self.uid = uid
        }
    }
}
