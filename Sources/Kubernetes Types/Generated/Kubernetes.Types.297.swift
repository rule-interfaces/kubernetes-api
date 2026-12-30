public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceConversion: Hashable, Sendable, JSON.Coded {
        public var strategy: String
        public var webhook: Kubernetes.ApiextensionsV1WebhookConversion?

        public init(strategy: String, webhook: Kubernetes.ApiextensionsV1WebhookConversion? = nil) {
            self.strategy = strategy
            self.webhook = webhook
        }
    }
}
