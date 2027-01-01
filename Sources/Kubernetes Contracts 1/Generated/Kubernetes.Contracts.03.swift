public import Async_Sequence
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts1.Core.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(namespace: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1EventList
            func create(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.CreateQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Events.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Event>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1EventList
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Event
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.ReplaceQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Events.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Event>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Event>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Events.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1EventDeletion>
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "events"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "events"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "events"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Events.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Event.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Event.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "events"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "events"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.GetQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "events"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Events.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Event.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Event.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        "events"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Event.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Event.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "events"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Events.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1EventDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1EventDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("involvedObject")
        public var involvedObject: Kubernetes.CoreV1ObjectReference
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var action: String?
        @Named("apiVersion")
        public var apiVersion: String?
        public var count: Int32?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("firstTimestamp")
        public var firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kind: String?
        @Named("lastTimestamp")
        public var lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var related: Kubernetes.CoreV1ObjectReference?
        @Named("reportingComponent")
        public var reportingComponent: String?
        @Named("reportingInstance")
        public var reportingInstance: String?
        public var series: Kubernetes.CoreV1EventSeries?
        public var source: Kubernetes.CoreV1EventSource?
        public var type: String?

        @inline(never)
        public init(
            involvedObject: Kubernetes.CoreV1ObjectReference,
            metadata: Kubernetes.MetaV1ObjectMeta,
            action: String? = nil,
            apiVersion: String? = nil,
            count: Int32? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kind: String? = nil,
            lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil,
            related: Kubernetes.CoreV1ObjectReference? = nil,
            reportingComponent: String? = nil,
            reportingInstance: String? = nil,
            series: Kubernetes.CoreV1EventSeries? = nil,
            source: Kubernetes.CoreV1EventSource? = nil,
            type: String? = nil
        ) {
            self.involvedObject = involvedObject
            self.metadata = metadata
            self.action = action
            self.apiVersion = apiVersion
            self.count = count
            self.eventTime = eventTime
            self.firstTimestamp = firstTimestamp
            self.kind = kind
            self.lastTimestamp = lastTimestamp
            self.message = message
            self.reason = reason
            self.related = related
            self.reportingComponent = reportingComponent
            self.reportingInstance = reportingInstance
            self.series = series
            self.source = source
            self.type = type
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("involvedObject")
        public var involvedObject: Kubernetes.CoreV1ObjectReference
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var action: String?
        @Named("apiVersion")
        public var apiVersion: String?
        public var count: Int32?
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("firstTimestamp")
        public var firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var kind: String?
        @Named("lastTimestamp")
        public var lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var reason: String?
        public var related: Kubernetes.CoreV1ObjectReference?
        @Named("reportingComponent")
        public var reportingComponent: String?
        @Named("reportingInstance")
        public var reportingInstance: String?
        public var series: Kubernetes.CoreV1EventSeries?
        public var source: Kubernetes.CoreV1EventSource?
        public var type: String?

        @inline(never)
        public init(
            involvedObject: Kubernetes.CoreV1ObjectReference,
            metadata: Kubernetes.MetaV1ObjectMeta,
            action: String? = nil,
            apiVersion: String? = nil,
            count: Int32? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            kind: String? = nil,
            lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            reason: String? = nil,
            related: Kubernetes.CoreV1ObjectReference? = nil,
            reportingComponent: String? = nil,
            reportingInstance: String? = nil,
            series: Kubernetes.CoreV1EventSeries? = nil,
            source: Kubernetes.CoreV1EventSource? = nil,
            type: String? = nil
        ) {
            self.involvedObject = involvedObject
            self.metadata = metadata
            self.action = action
            self.apiVersion = apiVersion
            self.count = count
            self.eventTime = eventTime
            self.firstTimestamp = firstTimestamp
            self.kind = kind
            self.lastTimestamp = lastTimestamp
            self.message = message
            self.reason = reason
            self.related = related
            self.reportingComponent = reportingComponent
            self.reportingInstance = reportingInstance
            self.series = series
            self.source = source
            self.type = type
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Events.Request {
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
