import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SelfSubjectRulesReview: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AuthorizationV1SelfSubjectRulesReviewSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AuthorizationV1SubjectRulesReviewStatus?

        public init(
            spec: Kubernetes.AuthorizationV1SelfSubjectRulesReviewSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AuthorizationV1SubjectRulesReviewStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
