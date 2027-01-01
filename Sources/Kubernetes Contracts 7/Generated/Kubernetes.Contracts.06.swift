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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evictions: Evictions.Interface, Sendable {
        public protocol Interface {
            var status: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Status { get }
            func watch(
                namespace: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionList
            func create(
                namespace: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.CreateQuery,
                _ request: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1Eviction>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1Eviction
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ReplaceQuery,
                _ request: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1Eviction>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1Eviction>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteQuery,
                _ request: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1EvictionDeletion>
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions: HTTP.Interface {}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery.self)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.LifecycleV1alpha1Eviction.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.LifecycleV1alpha1Eviction.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        \.name
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.GetQuery.self)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        \.name
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.LifecycleV1alpha1Eviction.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.LifecycleV1alpha1Eviction.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        \.name
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.LifecycleV1alpha1Eviction.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.LifecycleV1alpha1Eviction.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/lifecycle.k8s.io/v1alpha1/namespaces"
        \.namespace
        "evictions"
        \.name
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.LifecycleV1alpha1EvictionDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.LifecycleV1alpha1EvictionDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions {
    public enum Request {}
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.LifecycleV1alpha1EvictionSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.LifecycleV1alpha1EvictionStatus?

        public init(
            spec: Kubernetes.LifecycleV1alpha1EvictionSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.LifecycleV1alpha1EvictionStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.LifecycleV1alpha1EvictionSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.LifecycleV1alpha1EvictionStatus?

        public init(
            spec: Kubernetes.LifecycleV1alpha1EvictionSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.LifecycleV1alpha1EvictionStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request {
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
