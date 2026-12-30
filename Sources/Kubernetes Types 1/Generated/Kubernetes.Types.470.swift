public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1ServiceBackendPort: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var number: Int32?

        public init(name: String? = nil, number: Int32? = nil) {
            self.name = name
            self.number = number
        }
    }
}
