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
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts4.Apps.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ControllerRevisions: ControllerRevisions.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevisionList
            func create(
                namespace: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.CreateQuery,
                _ request: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevision>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevisionList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1ControllerRevision
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ReplaceQuery,
                _ request: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevision>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevision>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteQuery,
                _ request: KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1ControllerRevisionDeletion>
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions: HTTP.Interface {}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ListQuery.self)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1ControllerRevision.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1ControllerRevision.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        \.name
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.GetQuery.self)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        \.name
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1ControllerRevision.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1ControllerRevision.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        \.name
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1ControllerRevision.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1ControllerRevision.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/apps/v1/namespaces"
        \.namespace
        "controllerrevisions"
        \.name
        HTTP.Query.form(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AppsV1ControllerRevisionDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AppsV1ControllerRevisionDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions {
    public enum Request {}
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var revision: Int64?

        public init(data: JSON, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, revision: Int64? = nil) {
            self.data = data
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.revision = revision
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteCollectionQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCollection: Hashable, Sendable, JSON.Coded {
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var revision: Int64?

        public init(data: JSON, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, revision: Int64? = nil) {
            self.data = data
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.revision = revision
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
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

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Apps.V1.Namespaces.ControllerRevisions.Request {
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
