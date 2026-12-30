import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest
            func replace(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
            func patch(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status: HTTP.Interface {}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status {
    public enum Request {}
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?

        public init(pretty: String? = nil, dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil) {
            self.pretty = pretty
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?
        public var force: Bool?

        public init(pretty: String? = nil, dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil, force: Bool? = nil) {
            self.pretty = pretty
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
            self.force = force
        }
    }
}
