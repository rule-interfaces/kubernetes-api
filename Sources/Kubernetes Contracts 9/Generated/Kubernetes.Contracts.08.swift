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

extension KubernetesContracts9.Storage.V1.VolumeAttachments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1VolumeAttachment
            func replace(
                name: String,
                _ query: KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1VolumeAttachment>
            func patch(
                name: String,
                _ query: KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1VolumeAttachment>
        }
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status: HTTP.Interface {}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storage.k8s.io/v1/volumeattachments"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/storage.k8s.io/v1/volumeattachments"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1VolumeAttachment.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1VolumeAttachment.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/storage.k8s.io/v1/volumeattachments"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1VolumeAttachment.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1VolumeAttachment.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status {
    public enum Request {}
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request {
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

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.StorageV1VolumeAttachmentSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.StorageV1VolumeAttachmentStatus?

        @inline(never)
        public init(
            spec: Kubernetes.StorageV1VolumeAttachmentSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.StorageV1VolumeAttachmentStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts9.Storage.V1.VolumeAttachments.Status.Request {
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
