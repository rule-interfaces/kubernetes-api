public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroup {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroup {
    public var status: Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroup.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroup.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroup {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroup {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroup {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup> {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup> {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
