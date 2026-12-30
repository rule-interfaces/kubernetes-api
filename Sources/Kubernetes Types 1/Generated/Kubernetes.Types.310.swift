public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeHealthCondition: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var status: String
        public var message: String?

        public init(reason: String, status: String, message: String? = nil) {
            self.reason = reason
            self.status = status
            self.message = message
        }
    }
}
