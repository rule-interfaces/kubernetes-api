public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Kubernetes_Contracts_1
public import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension KubernetesContracts10.Core.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            var configMaps: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps { get }
            var endpoints: KubernetesContracts1.Core.V1.Namespaces.Endpoints { get }
            var events: KubernetesContracts1.Core.V1.Namespaces.Events { get }
            var limitRanges: KubernetesContracts1.Core.V1.Namespaces.LimitRanges { get }
            var persistentVolumeClaims: KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims { get }
            var pods: KubernetesContracts1.Core.V1.Namespaces.Pods { get }
            var podTemplates: KubernetesContracts1.Core.V1.Namespaces.PodTemplates { get }
            var replicationControllers: KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers { get }
            var resourceQuotas: KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas { get }
            var secrets: KubernetesContracts1.Core.V1.Namespaces.Secrets { get }
            var serviceAccounts: KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts { get }
            var services: KubernetesContracts2.Core.V1.Namespaces.Services { get }
            var finalize: KubernetesContracts2.Core.V1.Namespaces.Finalize { get }
            var status: KubernetesContracts2.Core.V1.Namespaces.Status { get }
            func watch(_ query: KubernetesContracts10.Core.V1.Namespaces.Request.ListQuery) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(_ query: KubernetesContracts10.Core.V1.Namespaces.Request.ListQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1NamespaceList
            func create(
                _ query: KubernetesContracts10.Core.V1.Namespaces.Request.CreateQuery,
                _ request: KubernetesContracts10.Core.V1.Namespaces.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace>
            func bindings(
                namespace: String,
                _ query: KubernetesContracts10.Core.V1.Namespaces.Request.BindingsQuery,
                _ request: KubernetesContracts10.Core.V1.Namespaces.Request.Bindings
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Binding>
            func get(namespace: String, _ query: KubernetesContracts10.Core.V1.Namespaces.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace
            func replace(
                namespace: String,
                _ query: KubernetesContracts10.Core.V1.Namespaces.Request.ReplaceQuery,
                _ request: KubernetesContracts10.Core.V1.Namespaces.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace>
            func patch(
                namespace: String,
                _ query: KubernetesContracts10.Core.V1.Namespaces.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace>
            func delete(
                namespace: String,
                _ query: KubernetesContracts10.Core.V1.Namespaces.Request.DeleteQuery,
                _ request: KubernetesContracts10.Core.V1.Namespaces.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1NamespaceDeletion>
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces: HTTP.Interface {}

extension KubernetesContracts10.Core.V1.Namespaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.ListQuery.self)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts10.Core.V1.Namespaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts10.Core.V1.Namespaces.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Namespace.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Namespace.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Bindings: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "bindings"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.BindingsQuery.self)
        HTTP.Body.json(KubernetesContracts10.Core.V1.Namespaces.Request.Bindings.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Binding.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Binding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.GetQuery.self)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts10.Core.V1.Namespaces.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Namespace.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Namespace.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Namespace.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Namespace.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        HTTP.Query.form(KubernetesContracts10.Core.V1.Namespaces.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts10.Core.V1.Namespaces.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1NamespaceDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1NamespaceDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public enum Request {}
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("allowWatchBookmarks")
        public var allowWatchBookmarks: Bool?
        public var `continue`: String?
        @Named("fieldSelector")
        public var fieldSelector: String?
        @Named("labelSelector")
        public var labelSelector: String?
        public var limit: Int64?
        @Named("resourceVersion")
        public var resourceVersion: String?
        @Named("resourceVersionMatch")
        public var resourceVersionMatch: String?
        @Named("sendInitialEvents")
        public var sendInitialEvents: Bool?
        @Named("shardSelector")
        public var shardSelector: String?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int64?

        public init(
            pretty: String? = nil,
            allowWatchBookmarks: Bool? = nil,
            continue: String? = nil,
            fieldSelector: String? = nil,
            labelSelector: String? = nil,
            limit: Int64? = nil,
            resourceVersion: String? = nil,
            resourceVersionMatch: String? = nil,
            sendInitialEvents: Bool? = nil,
            shardSelector: String? = nil,
            timeoutSeconds: Int64? = nil
        ) {
            self.pretty = pretty
            self.allowWatchBookmarks = allowWatchBookmarks
            self.`continue` = `continue`
            self.fieldSelector = fieldSelector
            self.labelSelector = labelSelector
            self.limit = limit
            self.resourceVersion = resourceVersion
            self.resourceVersionMatch = resourceVersionMatch
            self.sendInitialEvents = sendInitialEvents
            self.shardSelector = shardSelector
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.CoreV1NamespaceSpec?
        public var status: Kubernetes.CoreV1NamespaceStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.CoreV1NamespaceSpec? = nil,
            status: Kubernetes.CoreV1NamespaceStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BindingsQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bindings: Hashable, Sendable, JSON.Coded {
        public var target: Kubernetes.CoreV1ObjectReference
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(target: Kubernetes.CoreV1ObjectReference, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.target = target
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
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

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.CoreV1NamespaceSpec?
        public var status: Kubernetes.CoreV1NamespaceStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.CoreV1NamespaceSpec? = nil,
            status: Kubernetes.CoreV1NamespaceStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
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

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("dryRun")
        public var dryRun: [String]?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: Int64?
        @Named("ignoreStoreReadErrorWithClusterBreakingPotential")
        public var ignoreStoreReadErrorWithClusterBreakingPotential: Bool?
        public var kind: String?
        @Named("orphanDependents")
        public var orphanDependents: Bool?
        public var preconditions: Kubernetes.MetaV1Preconditions?
        @Named("propagationPolicy")
        public var propagationPolicy: String?

        public init(
            apiVersion: String? = nil,
            dryRun: [String]? = nil,
            gracePeriodSeconds: Int64? = nil,
            ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
            kind: String? = nil,
            orphanDependents: Bool? = nil,
            preconditions: Kubernetes.MetaV1Preconditions? = nil,
            propagationPolicy: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.dryRun = dryRun
            self.gracePeriodSeconds = gracePeriodSeconds
            self.ignoreStoreReadErrorWithClusterBreakingPotential = ignoreStoreReadErrorWithClusterBreakingPotential
            self.kind = kind
            self.orphanDependents = orphanDependents
            self.preconditions = preconditions
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias ConfigMaps = KubernetesContracts1.Core.V1.Namespaces.ConfigMaps
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Endpoints = KubernetesContracts1.Core.V1.Namespaces.Endpoints
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Events = KubernetesContracts1.Core.V1.Namespaces.Events
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias LimitRanges = KubernetesContracts1.Core.V1.Namespaces.LimitRanges
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias PersistentVolumeClaims = KubernetesContracts1.Core.V1.Namespaces.PersistentVolumeClaims
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Pods = KubernetesContracts1.Core.V1.Namespaces.Pods
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias PodTemplates = KubernetesContracts1.Core.V1.Namespaces.PodTemplates
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias ReplicationControllers = KubernetesContracts1.Core.V1.Namespaces.ReplicationControllers
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias ResourceQuotas = KubernetesContracts1.Core.V1.Namespaces.ResourceQuotas
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Secrets = KubernetesContracts1.Core.V1.Namespaces.Secrets
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias ServiceAccounts = KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Services = KubernetesContracts2.Core.V1.Namespaces.Services
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Finalize = KubernetesContracts2.Core.V1.Namespaces.Finalize
}

extension KubernetesContracts10.Core.V1.Namespaces {
    public typealias Status = KubernetesContracts2.Core.V1.Namespaces.Status
}
