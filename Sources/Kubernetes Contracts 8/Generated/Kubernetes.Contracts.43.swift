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

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1beta1PodGroup
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1beta1PodGroup>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1beta1PodGroup>
        }
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status: HTTP.Interface {}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io/v1beta1/namespaces"
        \.namespace
        "podgroups"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/scheduling.k8s.io/v1beta1/namespaces"
        \.namespace
        "podgroups"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1beta1PodGroup.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1beta1PodGroup.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/scheduling.k8s.io/v1beta1/namespaces"
        \.namespace
        "podgroups"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1beta1PodGroup.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1beta1PodGroup.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status {
    public enum Request {}
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request {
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

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.SchedulingV1beta1PodGroupSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.SchedulingV1beta1PodGroupStatus?

        public init(
            spec: Kubernetes.SchedulingV1beta1PodGroupSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.SchedulingV1beta1PodGroupStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts8.Scheduling.V1beta1.Namespaces.PodGroups.Status.Request {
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
