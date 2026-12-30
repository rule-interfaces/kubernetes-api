public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1HostAlias: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var hostnames: [String]?

        public init(ip: String, hostnames: [String]? = nil) {
            self.ip = ip
            self.hostnames = hostnames
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodOS: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
