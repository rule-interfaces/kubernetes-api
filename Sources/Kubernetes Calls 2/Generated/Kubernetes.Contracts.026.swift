public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1alpha1 {
    public struct MutatingAdmissionPolicyBindings: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration.V1alpha1 {
    public var mutatingAdmissionPolicyBindings: Kubernetes.Path.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBindingList {
        try await self.contract.admissionregistration.v1alpha1.mutatingAdmissionPolicyBindings.list(
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.ListQuery(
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
        try await self.contract.admissionregistration.v1alpha1.mutatingAdmissionPolicyBindings.watch(
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.ListQuery(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBindingSpec? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBinding {
        try await self.contract.admissionregistration.v1alpha1.mutatingAdmissionPolicyBindings.create(
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.Create(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBindingList {
        try await self.contract.admissionregistration.v1alpha1.mutatingAdmissionPolicyBindings.deleteCollection(
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.DeleteCollectionQuery(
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
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.DeleteCollection(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBindingSpec? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1alpha1MutatingAdmissionPolicyBinding> {
        try await self.contract.admissionregistration.v1alpha1.mutatingAdmissionPolicyBindings.create(
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1alpha1.MutatingAdmissionPolicyBindings.Request.Create(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        )
    }
}
