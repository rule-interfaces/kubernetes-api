import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1DaemonEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("Port")
        public var port: Int32

        public init(port: Int32) {
            self.port = port
        }
    }
}
