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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CompositePodGroups: CompositePodGroups.Interface, Sendable {
        public protocol Interface {
            var status: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status { get }
            func watch(
                namespace: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroupList
            func create(
                namespace: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.CreateQuery,
                _ request: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroupList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroup
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ReplaceQuery,
                _ request: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteQuery,
                _ request: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroupDeletion>
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups: HTTP.Interface {}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery.self)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1alpha3CompositePodGroup.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1alpha3CompositePodGroup.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        \.name
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.GetQuery.self)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        \.name
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1alpha3CompositePodGroup.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1alpha3CompositePodGroup.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        \.name
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1alpha3CompositePodGroup.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1alpha3CompositePodGroup.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/scheduling.k8s.io/v1alpha3/namespaces"
        \.namespace
        "compositepodgroups"
        \.name
        HTTP.Query.form(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.SchedulingV1alpha3CompositePodGroupDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.SchedulingV1alpha3CompositePodGroupDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups {
    public enum Request {}
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus?

        public init(
            spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus?

        public init(
            spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request {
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
