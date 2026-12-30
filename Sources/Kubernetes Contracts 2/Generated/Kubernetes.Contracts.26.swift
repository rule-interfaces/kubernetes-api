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

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3DeviceTaintRule
            func replace(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3DeviceTaintRule>
            func patch(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3DeviceTaintRule>
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status: HTTP.Interface {}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3/devicetaintrules"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/resource.k8s.io/v1alpha3/devicetaintrules"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3DeviceTaintRule.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3DeviceTaintRule.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/resource.k8s.io/v1alpha3/devicetaintrules"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3DeviceTaintRule.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3DeviceTaintRule.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status {
    public enum Request {}
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus?

        public init(
            spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request {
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
