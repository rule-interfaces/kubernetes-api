public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodDNSConfig: Hashable, Sendable, JSON.Coded {
        public var nameservers: [String]?
        public var options: [Kubernetes.CoreV1PodDNSConfigOption]?
        public var searches: [String]?

        public init(nameservers: [String]? = nil, options: [Kubernetes.CoreV1PodDNSConfigOption]? = nil, searches: [String]? = nil) {
            self.nameservers = nameservers
            self.options = options
            self.searches = searches
        }
    }
}
