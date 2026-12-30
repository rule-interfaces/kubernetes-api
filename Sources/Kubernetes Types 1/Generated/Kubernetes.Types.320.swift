public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceClaim: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var request: String?

        public init(name: String, request: String? = nil) {
            self.name = name
            self.request = request
        }
    }
}
