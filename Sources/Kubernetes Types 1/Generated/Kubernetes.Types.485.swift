import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2NodeAllocatableMapping: Hashable, Sendable, JSON.Coded {
        @Named("capacityKey")
        public var capacityKey: String?
        @Named("capacityMultiplier")
        public var capacityMultiplier: String?
        @Named("deviceMultiplier")
        public var deviceMultiplier: String?

        public init(capacityKey: String? = nil, capacityMultiplier: String? = nil, deviceMultiplier: String? = nil) {
            self.capacityKey = capacityKey
            self.capacityMultiplier = capacityMultiplier
            self.deviceMultiplier = deviceMultiplier
        }
    }
}
