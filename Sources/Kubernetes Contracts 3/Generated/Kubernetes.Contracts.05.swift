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

extension KubernetesContracts3.Admissionregistration.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MutatingWebhookConfigurations: MutatingWebhookConfigurations.Interface, Sendable {
        public protocol Interface {
            func watch(
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationList
            func create(
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.CreateQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration>
            func deleteCollection(
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationList
            func get(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration
            func replace(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ReplaceQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration>
            func patch(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration>
            func delete(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationDeletion>
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations: HTTP.Interface {}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.GetQuery.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/admissionregistration.k8s.io/v1/mutatingwebhookconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationDeletion.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations {
    public enum Request {}
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.webhooks = webhooks
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]?

        public init(apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil, webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.webhooks = webhooks
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request {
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
