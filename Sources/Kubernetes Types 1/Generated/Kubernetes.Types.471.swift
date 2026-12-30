public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressPortStatus: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var port: Int32?
        public var `protocol`: String?

        public init(error: String? = nil, port: Int32? = nil, protocol: String? = nil) {
            self.error = error
            self.port = port
            self.`protocol` = `protocol`
        }
    }
}
