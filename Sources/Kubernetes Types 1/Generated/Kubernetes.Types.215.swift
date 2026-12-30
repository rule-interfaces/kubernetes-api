public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiregistrationV1ServiceReference: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var namespace: String?
        public var port: Int32?

        public init(name: String? = nil, namespace: String? = nil, port: Int32? = nil) {
            self.name = name
            self.namespace = namespace
            self.port = port
        }
    }
}
