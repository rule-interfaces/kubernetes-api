import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1WebhookConversion: Hashable, Sendable, JSON.Coded {
        @Named("conversionReviewVersions")
        public var conversionReviewVersions: [String]
        @Named("clientConfig")
        public var clientConfig: Kubernetes.ApiextensionsV1WebhookClientConfig?

        public init(conversionReviewVersions: [String], clientConfig: Kubernetes.ApiextensionsV1WebhookClientConfig? = nil) {
            self.conversionReviewVersions = conversionReviewVersions
            self.clientConfig = clientConfig
        }
    }
}
