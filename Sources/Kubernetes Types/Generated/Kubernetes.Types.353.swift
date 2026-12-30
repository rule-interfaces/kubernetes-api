import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceSubRequest: Hashable, Sendable, JSON.Coded {
        @Named("deviceClassName")
        public var deviceClassName: String
        public var name: String
        @Named("allocationMode")
        public var allocationMode: String?
        public var capacity: Kubernetes.ResourceV1CapacityRequirements?
        public var count: Int64?
        @Named("derivedAttributes")
        public var derivedAttributes: [Kubernetes.ResourceV1DeviceDerivedAttribute]?
        public var selectors: [Kubernetes.ResourceV1DeviceSelector]?
        public var tolerations: [Kubernetes.ResourceV1DeviceToleration]?

        public init(
            deviceClassName: String,
            name: String,
            allocationMode: String? = nil,
            capacity: Kubernetes.ResourceV1CapacityRequirements? = nil,
            count: Int64? = nil,
            derivedAttributes: [Kubernetes.ResourceV1DeviceDerivedAttribute]? = nil,
            selectors: [Kubernetes.ResourceV1DeviceSelector]? = nil,
            tolerations: [Kubernetes.ResourceV1DeviceToleration]? = nil
        ) {
            self.deviceClassName = deviceClassName
            self.name = name
            self.allocationMode = allocationMode
            self.capacity = capacity
            self.count = count
            self.derivedAttributes = derivedAttributes
            self.selectors = selectors
            self.tolerations = tolerations
        }
    }
}
