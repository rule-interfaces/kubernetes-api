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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleBindings: RoleBindings.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBindingList
            func create(
                namespace: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.CreateQuery,
                _ request: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBindingList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBinding
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ReplaceQuery,
                _ request: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteQuery,
                _ request: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBindingDeletion>
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings: HTTP.Interface {}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery.self)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.RbacV1RoleBinding.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.RbacV1RoleBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        \.name
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.GetQuery.self)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        \.name
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.RbacV1RoleBinding.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.RbacV1RoleBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        \.name
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.RbacV1RoleBinding.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.RbacV1RoleBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/rbac.authorization.k8s.io/v1/namespaces"
        \.namespace
        "rolebindings"
        \.name
        HTTP.Query.form(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.RbacV1RoleBindingDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.RbacV1RoleBindingDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings {
    public enum Request {}
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("roleRef")
        public var roleRef: Kubernetes.RbacV1RoleRef
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var subjects: [Kubernetes.RbacV1Subject]?

        public init(roleRef: Kubernetes.RbacV1RoleRef, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, subjects: [Kubernetes.RbacV1Subject]? = nil) {
            self.roleRef = roleRef
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.subjects = subjects
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("roleRef")
        public var roleRef: Kubernetes.RbacV1RoleRef
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var subjects: [Kubernetes.RbacV1Subject]?

        public init(roleRef: Kubernetes.RbacV1RoleRef, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, subjects: [Kubernetes.RbacV1Subject]? = nil) {
            self.roleRef = roleRef
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.subjects = subjects
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request {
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
