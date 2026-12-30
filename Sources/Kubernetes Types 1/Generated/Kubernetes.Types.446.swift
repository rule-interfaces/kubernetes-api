import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceHealth: Hashable, Sendable, JSON.Coded {
        @Named("resourceID")
        public var resourceId: String
        public var health: String?
        public var message: String?

        public init(resourceId: String, health: String? = nil, message: String? = nil) {
            self.resourceId = resourceId
            self.health = health
            self.message = message
        }
    }
}
