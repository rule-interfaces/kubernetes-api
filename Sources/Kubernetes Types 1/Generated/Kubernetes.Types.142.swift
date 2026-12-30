public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1HostIP: Hashable, Sendable, JSON.Coded {
        public var ip: String

        public init(ip: String) {
            self.ip = ip
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodIP: Hashable, Sendable, JSON.Coded {
        public var ip: String

        public init(ip: String) {
            self.ip = ip
        }
    }
}
