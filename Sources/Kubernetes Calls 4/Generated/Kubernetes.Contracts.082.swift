public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.RbacAuthorization.V1.Namespace {
    public struct RoleBindings: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.RbacAuthorization.V1.Namespace {
    public var roleBindings: Kubernetes.Path.RbacAuthorization.V1.Namespace.RoleBindings { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.RbacAuthorization.V1.Namespace.RoleBindings {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBindingList {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.list(
            namespace: self.namespace,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery(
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
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.watch(
            namespace: self.namespace,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ListQuery(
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
        roleRef: Kubernetes.RbacV1RoleRef,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        subjects: [Kubernetes.RbacV1Subject]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBinding {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.create(
            namespace: self.namespace,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Create(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBindingList {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollectionQuery(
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
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteCollection(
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
        roleRef: Kubernetes.RbacV1RoleRef,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        subjects: [Kubernetes.RbacV1Subject]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding> {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.create(
            namespace: self.namespace,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Create(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
        )
    }
}
