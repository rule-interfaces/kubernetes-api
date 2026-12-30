public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1GRPCAction: Hashable, Sendable, JSON.Coded {
        public var port: Int32
        public var mode: String?
        public var service: String?

        public init(port: Int32, mode: String? = nil, service: String? = nil) {
            self.port = port
            self.mode = mode
            self.service = service
        }
    }
}
