import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceClassSpec: Hashable, Sendable, JSON.Coded {
        public var config: [Kubernetes.ResourceV1beta2DeviceClassConfiguration]?
        @Named("extendedResourceName")
        public var extendedResourceName: String?
        @Named("extendedResourceRequest")
        public var extendedResourceRequest: Kubernetes.ResourceV1beta2ExtendedResourceRequest?
        public var selectors: [Kubernetes.ResourceV1beta2DeviceSelector]?

        public init(
            config: [Kubernetes.ResourceV1beta2DeviceClassConfiguration]? = nil,
            extendedResourceName: String? = nil,
            extendedResourceRequest: Kubernetes.ResourceV1beta2ExtendedResourceRequest? = nil,
            selectors: [Kubernetes.ResourceV1beta2DeviceSelector]? = nil
        ) {
            self.config = config
            self.extendedResourceName = extendedResourceName
            self.extendedResourceRequest = extendedResourceRequest
            self.selectors = selectors
        }
    }
}
