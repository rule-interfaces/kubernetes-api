public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var type: String

        public init(address: String, type: String) {
            self.address = address
            self.type = type
        }
    }
}
