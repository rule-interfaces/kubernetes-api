import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1CounterValueFrom: Hashable, Sendable, JSON.Coded {
        @Named("capacityName")
        public var capacityName: String

        public init(capacityName: String) {
            self.capacityName = capacityName
        }
    }
}
