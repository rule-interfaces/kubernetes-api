import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var exactly: Kubernetes.ResourceV1ExactDeviceRequest?
        @Named("firstAvailable")
        public var firstAvailable: [Kubernetes.ResourceV1DeviceSubRequest]?

        public init(name: String, exactly: Kubernetes.ResourceV1ExactDeviceRequest? = nil, firstAvailable: [Kubernetes.ResourceV1DeviceSubRequest]? = nil) {
            self.name = name
            self.exactly = exactly
            self.firstAvailable = firstAvailable
        }
    }
}
