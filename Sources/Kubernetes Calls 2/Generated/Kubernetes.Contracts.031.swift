public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1alpha1.Watch {
    public struct MutatingAdmissionPolicyBinding: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Admissionregistration.V1alpha1.Watch {
    public func mutatingAdmissionPolicyBinding(_ name: String) -> Kubernetes.Path.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBinding { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBinding {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        allowWatchBookmarks: Bool? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        pretty: String? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil,
        watch: Bool? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Stream<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure> {
        try await self.contract.admissionregistration.v1alpha1.watch.mutatingAdmissionPolicyBindings.get(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1alpha1.Watch.MutatingAdmissionPolicyBindings.Request.GetNameQuery(
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                pretty: pretty,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds,
                watch: watch
            )
        )
    }
}
