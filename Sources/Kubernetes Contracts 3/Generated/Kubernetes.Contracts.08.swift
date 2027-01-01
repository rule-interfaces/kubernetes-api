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
    public struct ValidatingAdmissionPolicyBindings: ValidatingAdmissionPolicyBindings.Interface, Sendable {
        public protocol Interface {
            func watch(
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingList
            func create(
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.CreateQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding>
            func deleteCollection(
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingList
            func get(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding
            func replace(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ReplaceQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding>
            func patch(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding>
            func delete(
                name: String,
                _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteQuery,
                _ request: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion>
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings: HTTP.Interface {}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.GetQuery.self)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/admissionregistration.k8s.io/v1/validatingadmissionpolicybindings"
        \.name
        HTTP.Query.form(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Delete.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion.Codec>>, Kubernetes.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings {
    public enum Request {}
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec, apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request {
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
