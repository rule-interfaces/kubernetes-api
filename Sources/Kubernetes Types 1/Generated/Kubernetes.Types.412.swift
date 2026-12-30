import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3ShareableSummaryStatus: Hashable, Sendable, JSON.Coded {
        @Named("fullyAvailableDevices")
        public var fullyAvailableDevices: Int32
        @Named("partiallyAvailableDevices")
        public var partiallyAvailableDevices: Int32
        public var capacity: [Kubernetes.ResourceV1alpha3ShareableCapacityStatus]?

        public init(fullyAvailableDevices: Int32, partiallyAvailableDevices: Int32, capacity: [Kubernetes.ResourceV1alpha3ShareableCapacityStatus]? = nil) {
            self.fullyAvailableDevices = fullyAvailableDevices
            self.partiallyAvailableDevices = partiallyAvailableDevices
            self.capacity = capacity
        }
    }
}
