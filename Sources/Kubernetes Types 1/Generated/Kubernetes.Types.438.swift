import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1HTTPGetAction: Hashable, Sendable, JSON.Coded {
        public var port: Kubernetes.IntOrString
        public var host: String?
        @Named("httpHeaders")
        public var httpHeaders: [Kubernetes.CoreV1HTTPHeader]?
        public var path: String?
        public var `protocol`: String?
        public var scheme: String?

        public init(port: Kubernetes.IntOrString, host: String? = nil, httpHeaders: [Kubernetes.CoreV1HTTPHeader]? = nil, path: String? = nil, protocol: String? = nil, scheme: String? = nil) {
            self.port = port
            self.host = host
            self.httpHeaders = httpHeaders
            self.path = path
            self.`protocol` = `protocol`
            self.scheme = scheme
        }
    }
}
