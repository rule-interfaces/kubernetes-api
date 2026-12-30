import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SessionAffinityConfig: Hashable, Sendable, JSON.Coded {
        @Named("clientIP")
        public var clientIp: Kubernetes.CoreV1ClientIPConfig?

        public init(clientIp: Kubernetes.CoreV1ClientIPConfig? = nil) {
            self.clientIp = clientIp
        }
    }
}
