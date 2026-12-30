import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1ParamKind: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?

        public init(apiVersion: String? = nil, kind: String? = nil) {
            self.apiVersion = apiVersion
            self.kind = kind
        }
    }
}
