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

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion
            func replace(
                name: String,
                _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion>
            func patch(
                name: String,
                _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion>
        }
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status: HTTP.Interface {}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/internal.apiserver.k8s.io/v1alpha1/storageversions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/internal.apiserver.k8s.io/v1alpha1/storageversions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiserverinternalV1alpha1StorageVersion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiserverinternalV1alpha1StorageVersion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/internal.apiserver.k8s.io/v1alpha1/storageversions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiserverinternalV1alpha1StorageVersion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiserverinternalV1alpha1StorageVersion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status {
    public enum Request {}
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request {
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

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var spec: JSON?
        public var status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus?

        public init(metadata: Kubernetes.MetaV1ObjectMeta, apiVersion: String? = nil, kind: String? = nil, spec: JSON? = nil, status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil) {
            self.metadata = metadata
            self.apiVersion = apiVersion
            self.kind = kind
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Status.Request {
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
