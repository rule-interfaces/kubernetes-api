import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ObjectFieldSelector: Hashable, Sendable, JSON.Coded {
        @Named("fieldPath")
        public var fieldPath: String
        @Named("apiVersion")
        public var apiVersion: String?

        public init(fieldPath: String, apiVersion: String? = nil) {
            self.fieldPath = fieldPath
            self.apiVersion = apiVersion
        }
    }
}
