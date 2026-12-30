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

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1StatefulSet
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1StatefulSet>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1StatefulSet>
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status: HTTP.Interface {}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apps/v1/namespaces"
        \.namespace
        "statefulsets"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/apps/v1/namespaces"
        \.namespace
        "statefulsets"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1StatefulSet.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1StatefulSet.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/apps/v1/namespaces"
        \.namespace
        "statefulsets"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1StatefulSet.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1StatefulSet.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status {
    public enum Request {}
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request {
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

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AppsV1StatefulSetSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AppsV1StatefulSetStatus?

        @inline(never)
        public init(
            spec: Kubernetes.AppsV1StatefulSetSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AppsV1StatefulSetStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request {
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
