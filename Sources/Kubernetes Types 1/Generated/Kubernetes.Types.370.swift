import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1SelectableField: Hashable, Sendable, JSON.Coded {
        @Named("jsonPath")
        public var jsonPath: String

        public init(jsonPath: String) {
            self.jsonPath = jsonPath
        }
    }
}
