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

extension KubernetesContracts3.Resource.V1beta2.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceClaimTemplates: ResourceClaimTemplates.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplateList
            func create(
                namespace: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.CreateQuery,
                _ request: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplateList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplate
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ReplaceQuery,
                _ request: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteQuery,
                _ request: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate>
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates: HTTP.Interface {}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ListQuery.self)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1beta2ResourceClaimTemplate.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1beta2ResourceClaimTemplate.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        \.name
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.GetQuery.self)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        \.name
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1beta2ResourceClaimTemplate.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1beta2ResourceClaimTemplate.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        \.name
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1beta2ResourceClaimTemplate.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1beta2ResourceClaimTemplate.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/resource.k8s.io/v1beta2/namespaces"
        \.namespace
        "resourceclaimtemplates"
        \.name
        HTTP.Query.form(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ResourceV1beta2ResourceClaimTemplate.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ResourceV1beta2ResourceClaimTemplate.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates {
    public enum Request {}
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request {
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
