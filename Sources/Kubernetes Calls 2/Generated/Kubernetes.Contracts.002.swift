public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1 {
    public struct ValidatingAdmissionPolicyBindings: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration.V1 {
    public var validatingAdmissionPolicyBindings: Kubernetes.Path.Admissionregistration.V1.ValidatingAdmissionPolicyBindings { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1.ValidatingAdmissionPolicyBindings {
    public func list(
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingList {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.list(
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery(
                pretty: pretty,
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            )
        )
    }

    public func watch(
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
    ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure> {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.watch(
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ListQuery(
                pretty: pretty,
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            )
        )
    }

    public func create(
        spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.create(
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func deleteCollection(
        pretty: String? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingList {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.deleteCollection(
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollectionQuery(
                pretty: pretty,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            ),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteCollection(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        )
    }

    public func createReply(
        spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding> {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.create(
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }
}
