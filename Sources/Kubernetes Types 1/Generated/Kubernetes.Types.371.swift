public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceSubresources: Hashable, Sendable, JSON.Coded {
        public var scale: Kubernetes.ApiextensionsV1CustomResourceSubresourceScale?
        public var status: JSON?

        public init(scale: Kubernetes.ApiextensionsV1CustomResourceSubresourceScale? = nil, status: JSON? = nil) {
            self.scale = scale
            self.status = status
        }
    }
}
