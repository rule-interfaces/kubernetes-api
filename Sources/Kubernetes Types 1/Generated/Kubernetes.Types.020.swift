import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ResourceQuotaSpec: Hashable, Sendable, JSON.Coded {
        public var hard: [String: String]?
        @Named("scopeSelector")
        public var scopeSelector: Kubernetes.CoreV1ScopeSelector?
        public var scopes: [String]?

        public init(hard: [String: String]? = nil, scopeSelector: Kubernetes.CoreV1ScopeSelector? = nil, scopes: [String]? = nil) {
            self.hard = hard
            self.scopeSelector = scopeSelector
            self.scopes = scopes
        }
    }
}
