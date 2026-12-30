public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1ServiceReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var namespace: String
        public var path: String?
        public var port: Int32?

        public init(name: String, namespace: String, path: String? = nil, port: Int32? = nil) {
            self.name = name
            self.namespace = namespace
            self.path = path
            self.port = port
        }
    }
}
