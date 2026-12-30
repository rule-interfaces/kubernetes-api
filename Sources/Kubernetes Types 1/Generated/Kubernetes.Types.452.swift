public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PortStatus: Hashable, Sendable, JSON.Coded {
        public var port: Int32
        public var `protocol`: String
        public var error: String?

        public init(port: Int32, protocol: String, error: String? = nil) {
            self.port = port
            self.`protocol` = `protocol`
            self.error = error
        }
    }
}
