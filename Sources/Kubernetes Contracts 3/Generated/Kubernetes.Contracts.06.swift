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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy
            func replace(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy>
            func patch(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy>
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status: HTTP.Interface {}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicies"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicy.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status {
    public enum Request {}
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicySpec?
        public var status: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicySpec? = nil,
            status: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicies.Status.Request {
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
