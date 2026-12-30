import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerPort: Hashable, Sendable, JSON.Coded {
        @Named("containerPort")
        public var containerPort: Int32
        @Named("hostIP")
        public var hostIp: String?
        @Named("hostPort")
        public var hostPort: Int32?
        public var name: String?
        public var `protocol`: String?

        public init(containerPort: Int32, hostIp: String? = nil, hostPort: Int32? = nil, name: String? = nil, protocol: String? = nil) {
            self.containerPort = containerPort
            self.hostIp = hostIp
            self.hostPort = hostPort
            self.name = name
            self.`protocol` = `protocol`
        }
    }
}
