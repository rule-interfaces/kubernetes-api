public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiregistrationV1APIServiceStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.ApiregistrationV1APIServiceCondition]?

        public init(conditions: [Kubernetes.ApiregistrationV1APIServiceCondition]? = nil) {
            self.conditions = conditions
        }
    }
}
