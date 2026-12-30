public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apiregistration.V1 {
    public struct ApiService: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Apiregistration.V1 {
    public func apiService(_ name: String) -> Kubernetes.Path.Apiregistration.V1.ApiService { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Apiregistration.V1.ApiService {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ApiregistrationV1APIService {
        try await self.contract.apiregistration.v1.apiServices.get(name: self.name, KubernetesContracts4.Apiregistration.V1.ApiServices.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.ApiregistrationV1APIServiceSpec? = nil,
        status: Kubernetes.ApiregistrationV1APIServiceStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiregistrationV1APIService {
        try await self.contract.apiregistration.v1.apiServices.replace(
            name: self.name,
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apiregistration.V1.ApiServices.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiregistrationV1APIService {
        try await self.contract.apiregistration.v1.apiServices.patch(name: self.name, query, request).body
    }

    public func delete(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiregistrationV1APIServiceDeletion {
        try await self.contract.apiregistration.v1.apiServices.delete(
            name: self.name,
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        ).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.ApiregistrationV1APIServiceSpec? = nil,
        status: Kubernetes.ApiregistrationV1APIServiceStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiregistrationV1APIService> {
        try await self.contract.apiregistration.v1.apiServices.replace(
            name: self.name,
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apiregistration.V1.ApiServices.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiregistrationV1APIService> {
        try await self.contract.apiregistration.v1.apiServices.patch(name: self.name, query, request)
    }

    public func deleteReply(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiregistrationV1APIServiceDeletion> {
        try await self.contract.apiregistration.v1.apiServices.delete(
            name: self.name,
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts4.Apiregistration.V1.ApiServices.Request.Delete(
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
}
