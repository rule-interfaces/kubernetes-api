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

extension KubernetesContracts2.Resource.V1alpha3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourcePoolStatusRequests: ResourcePoolStatusRequests.Interface, Sendable {
        public protocol Interface {
            var status: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Status { get }
            func watch(
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestList
            func create(
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.CreateQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
            func deleteCollection(
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestList
            func get(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest
            func replace(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ReplaceQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
            func patch(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
            func delete(
                name: String,
                _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteQuery,
                _ request: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest>
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests: HTTP.Interface {}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery.self)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.GetQuery.self)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/resource.k8s.io/v1alpha3/resourcepoolstatusrequests"
        \.name
        HTTP.Query.form(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests {
    public enum Request {}
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus?

        public init(
            metadata: Kubernetes.MetaV1ObjectMeta,
            spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
        ) {
            self.metadata = metadata
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.status = status
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta
        public var spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus?

        public init(
            metadata: Kubernetes.MetaV1ObjectMeta,
            spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
        ) {
            self.metadata = metadata
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.status = status
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request {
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
