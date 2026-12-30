import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceClassSpec: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1DeviceClassConfiguration]?
        @Named("extendedResourceName")
        public var extendedResourceName: String?
        @Named("extendedResourceRequest")
        public var extendedResourceRequest: Kubernetes.ResourceV1ExtendedResourceRequest?
        public var selectors: [Kubernetes.ResourceV1DeviceSelector]?

        public init(
            config: [Kubernetes.ResourceV1DeviceClassConfiguration]? = nil,
            extendedResourceName: String? = nil,
            extendedResourceRequest: Kubernetes.ResourceV1ExtendedResourceRequest? = nil,
            selectors: [Kubernetes.ResourceV1DeviceSelector]? = nil
        ) {
            self.config = config
            self.extendedResourceName = extendedResourceName
            self.extendedResourceRequest = extendedResourceRequest
            self.selectors = selectors
        }
    }
}
