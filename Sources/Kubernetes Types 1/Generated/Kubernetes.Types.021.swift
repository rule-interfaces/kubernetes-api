public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceQuotaStatus: Hashable, Sendable, JSON.Coded {
        public var hard: [String: String]?
        public var used: [String: String]?

        public init(hard: [String: String]? = nil, used: [String: String]? = nil) {
            self.hard = hard
            self.used = used
        }
    }
}
