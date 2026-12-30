import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts4.Authorization.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SelfSubjectRulesReviews: SelfSubjectRulesReviews.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request.CreateQuery,
                _ request: KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthorizationV1SelfSubjectRulesReview>
        }
    }
}

extension KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews: HTTP.Interface {}

extension KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/authorization.k8s.io/v1/selfsubjectrulesreviews"
        HTTP.Query.form(KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AuthorizationV1SelfSubjectRulesReview.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AuthorizationV1SelfSubjectRulesReview.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews {
    public enum Request {}
}

extension KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?
        public var pretty: String?

        public init(dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil, pretty: String? = nil) {
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Authorization.V1.SelfSubjectRulesReviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
