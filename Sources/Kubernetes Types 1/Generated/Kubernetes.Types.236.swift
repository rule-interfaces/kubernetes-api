import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2CrossVersionObjectReference: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var name: String
        @Named("apiVersion")
        public var apiVersion: String?

        public init(kind: String, name: String, apiVersion: String? = nil) {
            self.kind = kind
            self.name = name
            self.apiVersion = apiVersion
        }
    }
}
