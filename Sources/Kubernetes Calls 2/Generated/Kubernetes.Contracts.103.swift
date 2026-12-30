public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet {
    public var status: Kubernetes.Path.Apps.V1.Namespace.StatefulSet.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Apps.V1.Namespace.StatefulSet.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1StatefulSet {
        try await self.contract.apps.v1.namespaces.statefulSets.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.AppsV1StatefulSetSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1StatefulSetStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1StatefulSet {
        try await self.contract.apps.v1.namespaces.statefulSets.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1StatefulSet {
        try await self.contract.apps.v1.namespaces.statefulSets.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.AppsV1StatefulSetSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1StatefulSetStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1StatefulSet> {
        try await self.contract.apps.v1.namespaces.statefulSets.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.StatefulSets.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1StatefulSet> {
        try await self.contract.apps.v1.namespaces.statefulSets.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
