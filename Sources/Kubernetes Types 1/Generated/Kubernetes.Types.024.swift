import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ServiceAccount: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("automountServiceAccountToken")
        public var automountServiceAccountToken: Bool?
        @Named("imagePullSecrets")
        public var imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var secrets: [Kubernetes.CoreV1ObjectReference]?

        public init(
            apiVersion: String? = nil,
            automountServiceAccountToken: Bool? = nil,
            imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            secrets: [Kubernetes.CoreV1ObjectReference]? = nil
        ) {
            self.apiVersion = apiVersion
            self.automountServiceAccountToken = automountServiceAccountToken
            self.imagePullSecrets = imagePullSecrets
            self.kind = kind
            self.metadata = metadata
            self.secrets = secrets
        }
    }
}
