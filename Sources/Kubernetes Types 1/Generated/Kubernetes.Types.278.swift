import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ResourceClaimConsumerReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var resource: String
        public var uid: String
        @Named("apiGroup")
        public var apiGroup: String?

        public init(name: String, resource: String, uid: String, apiGroup: String? = nil) {
            self.name = name
            self.resource = resource
            self.uid = uid
            self.apiGroup = apiGroup
        }
    }
}
